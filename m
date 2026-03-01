From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Sun, 01 Mar 2026 10:06:56 +0000
Message-ID: <495256.rc2868751591@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2868751591
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,143 @@
> [...]
> +        {
> +          REQUEST_TIMEOUT = "3000";
> +          REQUEST_RETRY = "10";
> +        }
> +      '';
> +      description = ''
> +        Environment variables for RSSHub.
> +        See https://docs.rsshub.app/deploy/config for available options.

```suggestion
        See <https://docs.rsshub.app/deploy/config> for available options.
```
