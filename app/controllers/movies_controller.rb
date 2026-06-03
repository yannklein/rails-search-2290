class MoviesController < ApplicationController
  def index
    # params[:query]
    @movies = Movie.all
    if params[:query].present?
      # SELECT * FROM movies WHERE title = ?, "Superman"
      # @movies = @movies.where(title: params[:query])

      # SELECT * FROM movies WHERE title ILIKE ?, "%Superman%"
      # @movies = @movies.where("title ILIKE ?", "%#{params[:query]}%")

      # SELECT * FROM movies WHERE title ILIKE ? OR synopsis ILIKE ?, "%Superman%", "%Superman%"
      # sql_query = "title ILIKE :query OR synopsis ILIKE :query"
      # @movies = @movies.where(sql_query, query: "%#{params[:query]}%")

      # SELECT *
      # FROM movies
      # JOIN directors ON movies.director_id = directors.id
      # WHERE
      #   movies.title ILIKE "%nolan%"
      #   OR movies.synopsis ILIKE "%nolan%"
      #   OR directors.first_name ILIKE "%nolan%"
      #   OR directors.last_name ILIKE "%nolan%"

      # sql_query = <<~SQL
      #   movies.title ILIKE :query
      #   OR movies.synopsis ILIKE :query
      #   OR directors.first_name ILIKE :query
      #   OR directors.last_name ILIKE :query
      # SQL
      # @movies = @movies.joins(:director).where(sql_query, query: "%#{params[:query]}%")
      # side note: @directors = Director.joins(:movies)

      # sql_query = <<~SQL
      #   movies.title @@ :query
      #   OR movies.synopsis @@ :query
      #   OR directors.first_name @@ :query
      #   OR directors.last_name @@ :query
      # SQL
      # @movies = @movies.joins(:director).where(sql_query, query: "%#{params[:query]}%")

      # @movies = Movie.search_by_title_and_synopsis(params[:query])
      @movies = Movie.global_search(params[:query])
    end
  end
end
