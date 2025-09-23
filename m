From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Tue, 23 Sep 2025 08:15:57 +0000
Message-ID: <445223.rc2371534844@nixpkgs.nixlore.dev>
In-Reply-To: <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev> <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#discussion_r2371534844
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix.nix b/nixos/modules/config/lix.nix
> @@ -0,0 +1,74 @@
> [...]
> +      type = types.raw;
> +      default = pkgs.lixPackageSets.stable;
> +      defaultText = literalExpression "pkgs.lixPackageSets.stable";
> +      example = literalExpression "pkgs.lixPackageSets.latest";
> +      description = ''
> +        This option specifies the set of Lix packages instance to use throughout the system.
> +
> +        It must contain the `lix` attribute at least.

```suggestion
        It must at least contain the `lix` attribute.
```
