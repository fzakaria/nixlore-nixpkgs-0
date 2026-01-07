From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmspub: fix build
Date: Wed, 07 Jan 2026 14:26:18 +0000
Message-ID: <477701.rc2668667206@nixpkgs.nixlore.dev>
In-Reply-To: <477701.patch.3e09be1d4bd4@nixpkgs.nixlore.dev>
References: <477701@nixpkgs.nixlore.dev> <477701.patch.3e09be1d4bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477701#discussion_r2668667206
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmspub/package.nix b/pkgs/by-name/li/libmspub/package.nix
> @@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libmspub/-/raw/main/buildfix.diff?ref_type=heads";
>        hash = "sha256-evxEoQ0a6YHoymR+SEJwqfr7rkWp3JnsWOD1tfYfZOw=";
>      })
> +    (fetchpatch {
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libmspub/-/raw/main/includes.patch?ref_type=heads";

This is very unstable. Please generate with commit hash.
