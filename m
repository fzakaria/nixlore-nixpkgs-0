From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ethercat: add myself as maintainer, fix license, add kernel modules
Date: Wed, 27 May 2026 15:44:17 +0000
Message-ID: <522126.rc3311988402@nixpkgs.nixlore.dev>
In-Reply-To: <522126.rc3311328877@nixpkgs.nixlore.dev>
References: <522126@nixpkgs.nixlore.dev> <522126.rc3311328877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522126#discussion_r3311988402
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel-module.nix b/pkgs/by-name/et/ethercat/kernel-module.nix
> @@ -0,0 +1,67 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  kernelModuleMakeFlags,
> +  kernel,
> +}:
> +let
> +  extraSupportedKernel = lib.elem (lib.versions.majorMinor kernel.version) [

Renaming and/or code comment suggestions welcome
