From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:21:53 +0000
Message-ID: <506976.rc4270105748@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270105748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,536 @@
> [...]
> +      type = lib.types.submodule {
> +        freeformType = jsonFormat.type;
> +        options.validate = lib.mkOption {
> +          type = lib.types.bool;
> +          default = true;
> +          description = ''
> +            Whether to check the state with the server's `--state-validate` at build time.
> +            Schema and reference errors then fail the Nix build instead of the server start.

```suggestion
            Whether to check the state option with the server's `--state-validate` flag at build time.
            Schema and reference errors then fail at build time instead of at runtime.
```
