From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: add patch to fix crashing on darwin
Date: Mon, 21 Jul 2025 01:06:20 +0000
Message-ID: <427036.rc2218038512@nixpkgs.nixlore.dev>
In-Reply-To: <427036.rc2218032202@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev> <427036.rc2218032202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036#discussion_r2218038512
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
> @@ -14,7 +14,7 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  version = "1.37.1.2";
> +  version = "1.37.1.2-unstable-2025-07-05";

can i ask _why_ it's not meant to be updated though? pkgs/readme.md says "If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format."
