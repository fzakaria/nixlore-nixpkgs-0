From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perfect_dark: un-vendor gzip; refactor derivation builder; add updateScript
Date: Sat, 06 Sep 2025 18:31:13 +0000
Message-ID: <440718.rc2328160735@nixpkgs.nixlore.dev>
In-Reply-To: <440718.patch.1b885219da43@nixpkgs.nixlore.dev>
References: <440718@nixpkgs.nixlore.dev> <440718.patch.1b885219da43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440718#discussion_r2328160735
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -2,12 +2,13 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  SDL2,
> +  sdl2-compat,

that's nice
