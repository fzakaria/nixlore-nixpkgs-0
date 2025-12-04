From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansifilter: use GitLab src
Date: Thu, 04 Dec 2025 14:59:29 +0000
Message-ID: <467425.rc2589423894@nixpkgs.nixlore.dev>
In-Reply-To: <467425.rc2588137490@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev> <467425.rc2588137490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425#discussion_r2589423894
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
> @@ -1,47 +1,46 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-jCgucC5mHkDwVtTKP92RBStxpouQCR7PHWkDt0y+9BM=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [
> -    boost
> -    lua

It seems not, this package seems to avoid using Cmake completely. The CMake build seems to be mainly useful for a desktop GUI application which at the moment I don't wish to add. Maybe in the future someone will want this GUI app and I won't mind reviewing their PR).
