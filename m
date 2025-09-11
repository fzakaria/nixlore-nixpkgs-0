From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 12:49:32 +0000
Message-ID: <441481.rc2340695650@nixpkgs.nixlore.dev>
In-Reply-To: <441481.rc2340673269@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev> <441481.rc2340673269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#discussion_r2340695650
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

gotta read up on that one :)

resolved in 0ebca7541f5900abcb2b17d6a0e1b9cb0f8df512
