From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 21:59:51 +0000
Message-ID: <584225.rc4503899623@nixpkgs.nixlore.dev>
In-Reply-To: <584225.rc4501848812@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev> <584225.rc4501848812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#discussion_r4503899623
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -1143,12 +1143,18 @@ let
>            virtualOwner = "root";
>            mtu = 1343;
>          };
> +        networking.interfaces.tun1 = {
> +          virtual = true;
> +          virtualOwner = null;
> +          virtualGroup = "root";

Ah, you're right. Ignore me
