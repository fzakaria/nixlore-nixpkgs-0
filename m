From: "zhangxy-2023" <zhangxy-2023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-ssh: init at 1.4.2
Date: Fri, 28 Nov 2025 05:36:29 +0000
Message-ID: <465634.rc2570528042@nixpkgs.nixlore.dev>
In-Reply-To: <465634.rc2569870034@nixpkgs.nixlore.dev>
References: <465634@nixpkgs.nixlore.dev> <465634.rc2569870034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465634#discussion_r2570528042
X-GitHub-Login: zhangxy-2023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-ssh/package.nix b/pkgs/by-name/ne/networkmanager-ssh/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    gtk4
> +  ];
> +
> +  buildInputs = [
> +    networkmanager
> +    glib
> +    gtk3
> +    gtk4

I was just following other NetworkManager plugins:

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-vpnc/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-openconnect/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-l2tp/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-ssh/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-sstp/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-strongswan/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-iodine/package.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/networkmanager-openvpn/package.nix
- 
All of them link both gtk3 and gtk4.
