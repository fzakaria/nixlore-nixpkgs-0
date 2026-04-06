From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Mon, 06 Apr 2026 16:35:26 +0000
Message-ID: <504272.rc3040484046@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3003920356@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3003920356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3040484046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/telemt.nix b/nixos/modules/services/networking/telemt.nix
> @@ -0,0 +1,178 @@
> [...]
> +          See the [upstream documentation](https://github.com/telemt/telemt/blob/main/docs/CONFIG_PARAMS.en.md) for available parameters.
> +        '';
> +      };
> +
> +      configFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        example = "/etc/secrets/telemt/config.toml";

```suggestion
        example = "/etc/secrets/telemt.toml";
```
