From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: 7.0.1 -> 7.0.2, unbreak; python3Packages.astropy-extension-helpers: merge into python3Packages.extension-helpers
Date: Wed, 15 Oct 2025 12:56:14 +0000
Message-ID: <451089.rc2432460544@nixpkgs.nixlore.dev>
In-Reply-To: <451089.rc2427525571@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev> <451089.rc2427525571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089#discussion_r2432460544
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
> @@ -1,67 +1,94 @@
> [...]
> +  dependencies = [
>      astropy
> -    astropy-helpers
> +    fsspec
>      numpy
> +    packaging
>      parfive
> +    parfive.optional-dependencies.ftp

Doh! Fixed both of these.
