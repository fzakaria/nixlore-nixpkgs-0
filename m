From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildArmTrustedFirmware: use lib.extendMkDerivation
Date: Thu, 28 Aug 2025 09:04:51 +0000
Message-ID: <437813.rc2306754803@nixpkgs.nixlore.dev>
In-Reply-To: <437813.patch.1898fb4be4cc@nixpkgs.nixlore.dev>
References: <437813@nixpkgs.nixlore.dev> <437813.patch.1898fb4be4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437813#discussion_r2306754803
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -1,134 +1,17 @@
>  {
> -  lib,
> -  stdenv,
> +  buildArmTrustedFirmware,
> +  buildPackages,
>    fetchFromGitHub,
>    fetchFromGitLab,

I believe a number of these arguments are now unused.
