From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nengo-gui: 0.4.9 -> 0.6.0
Date: Fri, 04 Dec 2026 11:22:23 +0000
Message-ID: <596543.rc4799127032@nixpkgs.nixlore.dev>
In-Reply-To: <596543.patch.05befbb9c2ee@nixpkgs.nixlore.dev>
References: <596543@nixpkgs.nixlore.dev> <596543.patch.05befbb9c2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596543#discussion_r4799127032
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
> @@ -7,7 +7,9 @@
>  python3Packages.buildPythonPackage (finalAttrs: {
>    pname = "nengo-gui";
>    version = "0.4.9";
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  build-system = with python3Packages; [ setuptools ];

Put that below the `src` please. It expands too much the space between the version and the `src`'s hash.
