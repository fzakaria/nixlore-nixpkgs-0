From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curv: 0.5-unstable-2025-01-20 -> 0.5-unstable-2026-01-17; enable jit; bump to eigen_5
Date: Mon, 19 Jan 2026 00:16:12 +0000
Message-ID: <477571.rc2702893910@nixpkgs.nixlore.dev>
In-Reply-To: <477571.rc2688359707@nixpkgs.nixlore.dev>
References: <477571@nixpkgs.nixlore.dev> <477571.rc2688359707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477571#discussion_r2702893910
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
> @@ -1,33 +1,39 @@
> [...]
>    unstableGitUpdater,
>  }:
> -
> +# build with gcc14 until curv has caught up
> +# see https://codeberg.org/doug-moen/curv/issues/269
> +let
> +  stdenv = gcc14Stdenv;
> +in

updated
