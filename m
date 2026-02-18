From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 18 Feb 2026 09:09:14 +0000
Message-ID: <484169.rc2821183000@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2731290724@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2731290724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2821183000
X-GitHub-Login: doronbehar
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

@Stunkymonkey this review comment is not resolved yet...
