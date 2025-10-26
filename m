From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Sun, 26 Oct 2025 16:24:55 +0000
Message-ID: <451380.rc2463904926@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2462091670@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2462091670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2463904926
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -3,63 +3,41 @@
> [...]
>      ytmusicapi
>    ];
>  
>    build-system = with python3Packages; [
> -    pip
>      setuptools
> -    wheel
> +    pip

It is, otherwise I get this:
```
       > pip3 install --prefix=/nix/store/3w92yslzavk3k4wdxkn9d65igs1vzg9z-monophony-4.0.2 --no-build-isolation --no-deps .
       > bash: line 1: pip3: command not found
       ```
