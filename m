From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cl-parse: init at 0.7.0
Date: Mon, 29 Sep 2025 01:15:46 +0000
Message-ID: <446984.rc2386483186@nixpkgs.nixlore.dev>
In-Reply-To: <446984.patch.9c7d895221ca@nixpkgs.nixlore.dev>
References: <446984@nixpkgs.nixlore.dev> <446984.patch.9c7d895221ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446984#discussion_r2386483186
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cl-parse/package.nix b/pkgs/by-name/cl/cl-parse/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  stdenv,
> +  buildPackages,
> +}:
> +
> +buildGoModule rec {

use finalAttrs
