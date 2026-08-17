From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeons: init 0.2.1
Date: Mon, 17 Aug 2026 23:09:32 +0000
Message-ID: <553734.rc3799451201@nixpkgs.nixlore.dev>
In-Reply-To: <553734.patch.c4eece51935d@nixpkgs.nixlore.dev>
References: <553734@nixpkgs.nixlore.dev> <553734.patch.c4eece51935d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553734#discussion_r3799451201
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {

Upstream has some extra Nix testing [here](https://github.com/n0-computer/pigeons/blob/main/nix/package.nix), might be a good idea to take a look and see what's useful here.
