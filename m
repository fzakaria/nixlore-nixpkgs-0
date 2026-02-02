From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.21.0 -> 0.22.0-unstable-2025-12-05
Date: Mon, 02 Feb 2026 10:02:56 +0000
Message-ID: <468140.rc2753526440@nixpkgs.nixlore.dev>
In-Reply-To: <468140.rc2753348063@nixpkgs.nixlore.dev>
References: <468140@nixpkgs.nixlore.dev> <468140.rc2753348063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468140#discussion_r2753526440
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -17,12 +17,13 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "lychee";
> -  version = "0.21.0";
> +  version = "0.22.0";

It is `0.22.0-unstable-2025-12-05`.

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
