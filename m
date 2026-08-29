From: "Sija" <Sija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ameba: 1.6.4 -> 1.7.0
Date: Sat, 29 Aug 2026 19:06:13 +0000
Message-ID: <556782.rc3887411134@nixpkgs.nixlore.dev>
In-Reply-To: <556782.patch.c834d5032aca@nixpkgs.nixlore.dev>
References: <556782@nixpkgs.nixlore.dev> <556782.patch.c834d5032aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556782#discussion_r3887411134
X-GitHub-Login: Sija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
> @@ -1,21 +1,21 @@
> [...]
>    fetchFromGitHub,
> -  crystal_1_17,
> +  crystal_1_19,
>    coreutils,
>  }:
>  let
> -  crystal = crystal_1_17;
> +  crystal = crystal_1_19;

This could use the regular, rolling `crystal` package.
