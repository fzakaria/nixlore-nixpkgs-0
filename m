From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-sqop: update homepage
Date: Mon, 15 Dec 2025 13:28:05 +0000
Message-ID: <470878.rc2619440894@nixpkgs.nixlore.dev>
In-Reply-To: <470878.patch.612883952546@nixpkgs.nixlore.dev>
References: <470878@nixpkgs.nixlore.dev> <470878.patch.612883952546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470878#discussion_r2619440894
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
> @@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = {
>      description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";
> -    homepage = "https://docs.sequoia-pgp.org/sqop/";
> +    homepage = "https://gitlab.com/sequoia-pgp/sequoia-sop";

Could you squash the commits to 1 commit, and use the `sequoia-sqop: ` prefix in the commit title? See `CONTRIBUTING.md`...
