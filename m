From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Wed, 16 Jul 2025 16:56:41 +0000
Message-ID: <425836.rc2210975928@nixpkgs.nixlore.dev>
In-Reply-To: <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev> <425836.patch.93f3f912bf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836#discussion_r2210975928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxxmatrix/package.nix b/pkgs/by-name/cx/cxxmatrix/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "C++ Matrix: The Matrix Reloaded in Terminals (Number falls, Banners, Matrix rains, Conway's Game of Life and Mandelbrot set) ";
> +    homepage = "https://github.com/akinomyoga/cxxmatrix";
> +    license = licenses.mit; 
> +    maintainers = [ maintainers.enk-it ];
> +    platforms = platforms.all;
> +  };
> +}

```suggestion
  meta = {
    description = "C++ Matrix: The Matrix Reloaded in Terminals (Number falls, Banners, Matrix rains, Conway's Game of Life and Mandelbrot set)";
    homepage = "https://github.com/akinomyoga/cxxmatrix";
    license = lib.licenses.mit; 
    maintainers = with lib.maintainers; [ enk-it ];
    platforms = lib.platforms.all;
  };
}
```
