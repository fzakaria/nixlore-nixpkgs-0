From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Sat, 07 Feb 2026 19:51:33 +0000
Message-ID: <484169.rc2777998628@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2731290724@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2731290724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2777998628
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nixosTests,
> +  simpleMode ? true,
> +}:
> +buildNpmPackage (finalAttrs: {
> +  version = "1.11.2";

@doronbehar I've been using it on my config for a while, works for 1.16.1 at least: https://github.com/diogotcorreia/dotfiles/commit/9c993eafe11cbe359b5381fb7fa2635aa8f8aac7
