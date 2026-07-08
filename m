From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Wed, 08 Jul 2026 12:05:52 +0000
Message-ID: <536963.rc3543753719@nixpkgs.nixlore.dev>
In-Reply-To: <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3543753719
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # dependencies
> +  colour,
> +  matplotlib,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "metbrewer";
> +  version = "1,0.2";

This is made up right? Also there's a typo here. Please use `0-unstable-YYYY-MM-DD`...
