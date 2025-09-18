From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptolyzer: clean up package from unwanted files
Date: Thu, 18 Sep 2025 07:11:54 +0000
Message-ID: <443734.rc2357780077@nixpkgs.nixlore.dev>
In-Reply-To: <443734.rc2356245930@nixpkgs.nixlore.dev>
References: <443734@nixpkgs.nixlore.dev> <443734.rc2356245930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443734#discussion_r2357780077
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -30,6 +31,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # https://gitlab.com/coroner/cryptolyzer/-/merge_requests/4
> +    (fetchpatch {
> +      url = "https://gitlab.com/coroner/cryptolyzer/-/commit/5ba89bc0bcc23fc7e8cd3eefb2d78b5a63f4fc66.patch";
> +      hash = "sha256-G6ToCuWKSitDjmWQ6f4UqgnYItEUtFlsAbZPyxeRr8E=";
> +    })

Good point. Done.
