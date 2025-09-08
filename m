From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 10:07:40 +0000
Message-ID: <440943.rc2329781207@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329781207
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1586,6 +1586,63 @@ let
> [...]
> +                ")$"
> +              ]) x != null;
> +        in
> +        {
> +          ipv4 = mkOptionType {
> +            name = "IPv4 address";
> +            description = "valid IPv4 address (a.b.c.d)";
> +            descriptionClass = "conjunction";

noun might be better: https://github.com/haylinmoore/nixpkgs/blob/7238b0acfa40a2cfa4ca248eb58a546c57c4c4f7/lib/types.nix#L180

```suggestion
            descriptionClass = "noun";
```
