From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Mon, 28 Jul 2025 09:24:18 +0000
Message-ID: <427723.rc2235537541@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2235537541
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +    assertions = [
> +      {
> +        assertion = cfg.logLevel >= 0 && cfg.logLevel <= 6;
> +        message = ''
> +          The log level needs to be between 0 and 6.
> +        '';
> +      }

```suggestion
```
This can be dropped if `lib.types.ints.between` is used!
