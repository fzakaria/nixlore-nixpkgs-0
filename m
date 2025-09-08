From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 10:07:58 +0000
Message-ID: <440943.rc2329781901@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329781901
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1586,6 +1586,63 @@ let
> [...]
> +            descriptionClass = "conjunction";
> +            check = isIpv4;
> +            inherit (str) merge;
> +          };
> +          ipv6 = mkOptionType {
> +            name = "IPv6 address";
> +            description = "valid IPv6 address following rfc5952, rfc6052, and rfc2765";
> +            descriptionClass = "conjunction";

same as above

```suggestion
            descriptionClass = "noun";
```
