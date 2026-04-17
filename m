From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderkittens: init at 0-unstable-2026-04-07
Date: Fri, 17 Apr 2026 17:05:15 +0000
Message-ID: <510853.rc3101970194@nixpkgs.nixlore.dev>
In-Reply-To: <510853.patch.e824b2d89cce@nixpkgs.nixlore.dev>
References: <510853@nixpkgs.nixlore.dev> <510853.patch.e824b2d89cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510853#discussion_r3101970194
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thunderkittens/package.nix b/pkgs/by-name/th/thunderkittens/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

Is finalAttrs unused?
