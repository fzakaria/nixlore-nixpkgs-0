From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast: 2.14.1 -> 2.17.0
Date: Tue, 03 Feb 2026 13:18:02 +0000
Message-ID: <484505.rc2759042026@nixpkgs.nixlore.dev>
In-Reply-To: <484505.patch.7d6605f80db8@nixpkgs.nixlore.dev>
References: <484505@nixpkgs.nixlore.dev> <484505.patch.7d6605f80db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484505#discussion_r2759042026
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
> @@ -44,15 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        --replace-fail "/usr/bin/awk" "${gawk}/bin/awk"
>      done
>  
>      for mk in src/build-system/Makefile.meta.in \
>          src/build-system/helpers/run_with_lock.c ; do
> -
> -        substituteInPlace $mk \
> +      substituteInPlace $mk \

This diff seems wrong. Why was the indentation changed?
