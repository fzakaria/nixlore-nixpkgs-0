From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Sun, 01 Mar 2026 09:29:51 +0000
Message-ID: <495256.rc2868706337@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2868706337
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,165 @@
> [...]
> +        Environment variables stored in files for RSSHub.
> +        It can be used for secrets like agenix, sops-nix, etc.
> +        See https://docs.rsshub.app/deploy/config for available options.
> +      '';
> +    };
> +
> +    redis = {
> +      enable = lib.mkEnableOption "Enable redis for rsshub.";

```suggestion
      enable = lib.mkEnableOption "redis for rsshub";
```
