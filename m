From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add networking configuration
Date: Fri, 24 Oct 2025 09:44:14 +0000
Message-ID: <455151.rc2459566785@nixpkgs.nixlore.dev>
In-Reply-To: <455151.patch.674175180128@nixpkgs.nixlore.dev>
References: <455151@nixpkgs.nixlore.dev> <455151.patch.674175180128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455151#discussion_r2459566785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/networking/default.nix b/nixos/modules/hardware/facter/networking/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    iface:
> +    # Only include network interfaces suitable for DHCP:
> +    # - Ethernet (most common)
> +    # - WLAN (WiFi)
> +    # - USB-Link (USB network adapters, tethering)
> +    # - Network Interface (generic/unknown type)
> +    # This implicitly excludes: Loopback, mainframe-specific interfaces (CTC, IUCV, HSI, ESCON)
> +    # See: https://github.com/numtide/hwinfo/blob/ea251a7/src/ids/src/class#L817-L874

Please use a long hash
