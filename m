From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Wed, 29 Oct 2025 09:18:17 +0000
Message-ID: <456511.rc2472252772@nixpkgs.nixlore.dev>
In-Reply-To: <456511.rc2471396714@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.rc2471396714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2472252772
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    darwin.DarwinTools # sw_vers
> +  ];
> +
> +  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
> +  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.

I took this from pyobjc-framework-Cocoa

I prefer not to change this now and maybe remove it completely once we update pyobjc-core + pyobjc-framework-* in the future to 12.0
