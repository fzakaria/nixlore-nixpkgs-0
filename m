From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchTraefikPlugin: init
Date: Mon, 25 Aug 2025 16:01:01 +0000
Message-ID: <436805.rc2298499706@nixpkgs.nixlore.dev>
In-Reply-To: <436805.rc2298475331@nixpkgs.nixlore.dev>
References: <436805@nixpkgs.nixlore.dev> <436805.rc2298475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436805#discussion_r2298499706
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, fetchzip }:
> +
> +lib.makeOverridable (

ohh that is so nice! I copied it from another fetcher, and I had no idea `extendMkDerivation` could be used outside of custom `stdenv`s.
