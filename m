From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 10:42:01 +0000
Message-ID: <566754.rc4103740567@nixpkgs.nixlore.dev>
In-Reply-To: <566754.patch.7f5817830171@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.patch.7f5817830171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4103740567
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist.nix b/nixos/modules/services/web-apps/grist.nix
> @@ -0,0 +1,247 @@
> [...]
> +          };
> +          GRIST_BOOT_KEY = mkOption {
> +            type = types.nullOr types.str;
> +            default = null;
> +            description = ''
> +              Grist password for first time configuration of your instance. You must remove it when your instance is configured.
> +
> +              If null, this will be unset

```suggestion
              If null, this will be unset.
```
