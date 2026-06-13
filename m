From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: add 'extraConfig' option
Date: Sat, 13 Jun 2026 19:39:37 +0000
Message-ID: <507312.rc3408505450@nixpkgs.nixlore.dev>
In-Reply-To: <507312.patch.693faedb738c@nixpkgs.nixlore.dev>
References: <507312@nixpkgs.nixlore.dev> <507312.patch.693faedb738c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507312#discussion_r3408505450
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -76,6 +76,24 @@ in
> [...]
>                };
> +
> +              extraConfig = lib.mkOption {
> +                type = lib.types.lines;
> +                default = "";
> +                description = ''
> +                  Extra frp TOML configuration included at the end of the generated configuration file.
> +                  Especially useful for [port range mapping](https://github.com/fatedier/frp?tab=readme-ov-file#port-range-mapping).

```suggestion
                  Especially useful for [port range mapping].
                  
                  [port range mapping]: https://github.com/fatedier/frp#port-range-mapping
```

The other link would not correctly navigate to the anchor for me.

Defining links out of line is much better for maintainable descriptions.
