From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 08 Sep 2026 12:42:38 +0000
Message-ID: <552103.rc3957997626@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3957997626
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +        Path to a file containing extra Stalwart environment variables in the systemd `EnvironmentFile` format.
> +        Refer to the [documentation](https://stalw.art/docs/configuration/environment-variables/) for config options.
> +
> +        This can be used to pass secrets and basic config to Stalwart without putting them in the Nix store.
> +      '';
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      example = "/run/secrets/stalwart-env";

```suggestion
      example = "/run/temporary-troubleshooting/stalwart-env";
```
…see previous comment above.
