From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: introduce source.json files per version
Date: Mon, 12 Oct 2026 07:42:12 +0000
Message-ID: <560786.rc4245681718@nixpkgs.nixlore.dev>
In-Reply-To: <560786.patch.a4525c1a3d64@nixpkgs.nixlore.dev>
References: <560786@nixpkgs.nixlore.dev> <560786.patch.a4525c1a3d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560786#discussion_r4245681718
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -1,12 +1,15 @@
> [...]
> +  jdk25,
>    lib,
> +  fetchurl,
>    stdenv,
>    gradle,
> +  nixpkgs-openjdk-updater,
>    extraConfig ? [ ],
> -  extraNativeBuildInputs ? [ ],

Corretto 25 passes `pandoc` as an extra native build input, is that no longer the case?
