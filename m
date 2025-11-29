From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dell-bios-fan-control: init package at 0-unstable-2022-01-19 and init module
Date: Sat, 29 Nov 2025 02:16:13 +0000
Message-ID: <465772.rc2572724147@nixpkgs.nixlore.dev>
In-Reply-To: <465772.patch.7324322b6f0a@nixpkgs.nixlore.dev>
References: <465772@nixpkgs.nixlore.dev> <465772.patch.7324322b6f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465772#discussion_r2572724147
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchgit,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dell-bios-fan-control";
> +  version = "20220119"; # upstream does not use versioning - use date of last commit

The version should be `0-unstable-20220119` per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
