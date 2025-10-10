From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Fri, 10 Oct 2025 07:47:06 +0000
Message-ID: <449896.rc2418800942@nixpkgs.nixlore.dev>
In-Reply-To: <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev> <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#discussion_r2418800942
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -249,7 +249,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
>  # Certificate Authorities
>  pkgs/by-name/ca/cacert @ajs124 @lukegb @mweinelt
>  pkgs/development/libraries/nss/ @ajs124 @lukegb @mweinelt
> -pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
> +pkgs/development/python-modules/by-name/bu/buildcatrust/ @ajs124 @lukegb @mweinelt

Let's move this change into the first commit - and migrate the buildcatrust package manually in the first commit already.
