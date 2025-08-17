From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 12:50:11 +0000
Message-ID: <432491.rc2280867663@nixpkgs.nixlore.dev>
In-Reply-To: <432491.patch.60074b67c3a6@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev> <432491.patch.60074b67c3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#discussion_r2280867663
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -35,6 +35,20 @@ in
>          '';
>        };
>  
> +      extraInputRulesEarly = lib.mkOption {
> +        type = lib.types.lines;
> +        default = "";
> +        example = "ip saddr { 69.171.224.0/19, 173.252.64.0/18 } counter drop";

Please use documentation prefixes. 

> The blocks 192.0.2.0/24 (TEST-NET-1), 198.51.100.0/24 (TEST-NET-2), and 203.0.113.0/24 (TEST-NET-3) are provided for use in documentation.

https://datatracker.ietf.org/doc/rfc5737/ 

> The prefix allocated for documentation purposes is 2001:DB8::/32

https://datatracker.ietf.org/doc/html/rfc3849
