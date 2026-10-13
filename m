From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: introduce source.json files per version
Date: Tue, 13 Oct 2026 09:30:25 +0000
Message-ID: <560786.rc4256962802@nixpkgs.nixlore.dev>
In-Reply-To: <560786.rc4245681718@nixpkgs.nixlore.dev>
References: <560786@nixpkgs.nixlore.dev> <560786.rc4245681718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560786#discussion_r4256962802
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

Weird. Well, assuming it isn't needed now then this is fine.
