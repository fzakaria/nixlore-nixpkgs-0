From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Fri, 08 Aug 2025 18:55:16 +0000
Message-ID: <425836.rc2263789106@nixpkgs.nixlore.dev>
In-Reply-To: <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev> <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836#discussion_r2263789106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxxmatrix/package.nix b/pkgs/by-name/cx/cxxmatrix/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  buildInputs = [ gawk ];
> +
> +  meta = {
> +    description = "C++ Matrix: The Matrix Reloaded in Terminals (Number falls, Banners, Matrix rains, Conway's Game of Life and Mandelbrot set)";

```suggestion
    description = "Matrix Reloaded in Terminals (Number falls, Banners, Matrix rains, Conway's Game of Life and Mandelbrot set)";
```
Not start with the package name.
Not start with the definite or an indefinite article.
