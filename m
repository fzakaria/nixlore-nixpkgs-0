From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asterix_decoder: init at 0.7.9
Date: Wed, 22 Oct 2025 19:14:25 +0000
Message-ID: <454494.rc2453112894@nixpkgs.nixlore.dev>
In-Reply-To: <454494.patch.e32337e6fee8@nixpkgs.nixlore.dev>
References: <454494@nixpkgs.nixlore.dev> <454494.patch.e32337e6fee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454494#discussion_r2453112894
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -986,6 +986,8 @@ self: super: with self; {
>  
>    asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
>  
> +  asterix_decoder = callPackage ../development/python-modules/asterix_decoder { };

ah, one more thing: in Nixpkgs, Python package names are normalized:
> Module names usually match their names on [pypi.org](https://pypi.org/), but normalized according to PEP 503/508. (e.g. Foo__Bar.baz -> foo-bar-baz). You can use the [Nixpkgs search website](https://search.nixos.org/packages) to find them as well (along with non-python packages).

https://github.com/NixOS/nixpkgs/blob/bd25fcc7b10478c02405c3cc30e25c9e2c0c9b2d/doc/languages-frameworks/python.section.md#ad-hoc-temporary-python-environment-with-nix-shell-ad-hoc-temporary-python-environment-with-nix-shell

this applies to both the file path, the attr name and the package's `pname`
