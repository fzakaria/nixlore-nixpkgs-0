From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 29 May 2026 13:35:58 +0000
Message-ID: <519077.rc3324666992@nixpkgs.nixlore.dev>
In-Reply-To: <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.patch.e746bfdc57ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r3324666992
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut2004/package.nix b/pkgs/by-name/ut/ut2004/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +  openal,
> +  sdl3,
> +  stdenv,
> +  unshield,
> +}:
> +
> +let
> +  iso = fetchurl {

Consider providing the `iso` as an attribute, so one can keep it in the nix-store to prevent it from redownloading. See this PR https://github.com/NixOS/nixpkgs/pull/525481
