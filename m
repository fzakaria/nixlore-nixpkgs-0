From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 07:59:08 +0000
Message-ID: <547171.rc3718926039@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3718926039
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
> @@ -0,0 +1,341 @@
> [...]
> +      default = { };
> +      type = lib.types.attrsOf generatorBackendModule;
> +    };
> +
> +    generators = lib.mkOption {
> +      description = ''
> +        A set of generators that can be used to generate files. Generators are
> +        scripts that produce files based on the values of other generators and

generators can also be standalone, in that they don't need another generator or input
