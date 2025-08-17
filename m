From: "pr2502" <pr2502@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 16:26:38 +0000
Message-ID: <432491.rc2280941643@nixpkgs.nixlore.dev>
In-Reply-To: <432491.rc2280867663@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev> <432491.rc2280867663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#discussion_r2280941643
X-GitHub-Login: pr2502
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

updated, thanks!
