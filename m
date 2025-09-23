From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 14.5.4 -> 15.19.0
Date: Tue, 23 Sep 2025 10:39:37 +0000
Message-ID: <437895.rc2371876340@nixpkgs.nixlore.dev>
In-Reply-To: <437895.patch.e949f19015a9@nixpkgs.nixlore.dev>
References: <437895@nixpkgs.nixlore.dev> <437895.patch.e949f19015a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437895#discussion_r2371876340
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
> @@ -41,7 +41,7 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "cypress";
> -  version = "14.5.4";
> +  version = "14.5.3";

Downgrade?
