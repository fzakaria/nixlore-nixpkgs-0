From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Sat, 14 Nov 2026 15:28:58 +0000
Message-ID: <572608.rc4574314500@nixpkgs.nixlore.dev>
In-Reply-To: <572608.rc4239280205@nixpkgs.nixlore.dev>
References: <572608@nixpkgs.nixlore.dev> <572608.rc4239280205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572608#discussion_r4574314500
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -4345,6 +4345,36 @@ let
> [...]
> +    "80-namespace-ns-tun.network"
> +    "80-namespace-ns.link"
> +    "80-namespace-ns.network"
> +    "80-vm-vt.link"
> +    "80-vm-vt.network"
> +    "80-wifi-adhoc.network"
> +    "99-default.link"
> +  ];

I added a test like this in https://github.com/NixOS/nixpkgs/pull/588236, please take a look.
