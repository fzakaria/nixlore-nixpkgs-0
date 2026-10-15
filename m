From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Thu, 15 Oct 2026 14:32:16 +0000
Message-ID: <445238.rc4284303834@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc4279961394@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc4279961394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4284303834
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  buildGoModule,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0.19.2";

Done. I previously put if off due to the new plugin system, but that's now also implemented.
