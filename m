From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Sat, 13 Sep 2025 03:34:46 +0000
Message-ID: <437073.rc2345831132@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2301524182@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2301524182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2345831132
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  fetchzip,
> +  traefik,
> +}:
> +
> +lib.extendMkDerivation {

We're no longer using `extendMkDerivation` because `fetchzip` does not support it.
