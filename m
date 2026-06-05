From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Fri, 05 Jun 2026 09:14:42 +0000
Message-ID: <527771.rc3361654198@nixpkgs.nixlore.dev>
In-Reply-To: <527771.patch.640c05e8f315@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.patch.640c05e8f315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3361654198
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -710,106 +710,136 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        inherit (prefixTests "systemd-initrd-networkd")
> +          systemd-initrd-networkd-basic
> +          systemd-initrd-networkd-doFlush
> +          systemd-initrd-networkd-dontFlush
> +          ;
> +      }
> +      // {
> +        inherit (prefixTests "systemd-boot")

Should we add the boot counting test here as well?
