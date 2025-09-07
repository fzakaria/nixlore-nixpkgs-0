From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Sun, 07 Sep 2025 22:25:17 +0000
Message-ID: <440943.rc2328869942@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2328869942
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1586,6 +1586,63 @@ let
> [...]
> +                "((25[0-5]|(2[0-4]|1{0,1}[0-9]){0,1}[0-9])\\.){3,3}"
> +                "(25[0-5]|(2[0-4]|1{0,1}[0-9]){0,1}[0-9])" # 2001:db8:3:4::192.0.2.33, 64:ff9b::192.0.2.33
> +                ")$"
> +              ]) x != null;
> +        in
> +        {
> +          ipv4 = mkOptionType {
> +            name = "ipv4 address";

Wonder if we should capitalize every instance of “ipv4” in these strings. Most of me thinks yes.
