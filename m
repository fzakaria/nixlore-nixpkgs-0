From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Thu, 21 May 2026 20:40:09 +0000
Message-ID: <512018.rc3284197593@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.4d4952ae28c7@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.4d4952ae28c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3284197593
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitea,
> +  nixosTests,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Note to self, replace with finalAttrs.
