From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivado: add vivado package
Date: Mon, 26 Oct 2026 02:56:18 +0000
Message-ID: <573308.rc4373591970@nixpkgs.nixlore.dev>
In-Reply-To: <573308.patch.487465b77d78@nixpkgs.nixlore.dev>
References: <573308@nixpkgs.nixlore.dev> <573308.patch.487465b77d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573308#discussion_r4373591970
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivado/package.nix b/pkgs/by-name/vi/vivado/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +  zlib,
> +
> +  # Select which devices support do you want to install. This string follows install_config.txt format.
> +  devices ? "Virtex UltraScale+ HBM:1,DocNav:1,Kintex UltraScale:1,Artix UltraScale+:1,Spartan-7:1,Artix-7:1,Virtex UltraScale+:1,Zynq UltraScale+ MPSoC:1,Zynq-7000:1,Virtex UltraScale+ 58G:1,Kintex-7:1,Install Devices for Kria SOMs and Starter Kits:1,Kintex UltraScale+:1",
> +}:
> +let
> +  pname = "vivado";
> +  version = "2025.2";

So is the plan to constantly bump this up ever major release of vivado? Iirc how the license works is that you buy a major release for a year and that’s the only one you get unless you buy the upgrade.

Would this script work on multiple releases?

Edit I mixed this up with virtuoso 🤦
