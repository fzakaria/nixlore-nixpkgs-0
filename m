From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.3 -> 1.35.4, vaultwarden.webvault: 2026.1.0+0 -> 2026.1.1+0
Date: Wed, 25 Feb 2026 02:36:37 +0000
Message-ID: <493483.rc2850498866@nixpkgs.nixlore.dev>
In-Reply-To: <493483.rc2850481076@nixpkgs.nixlore.dev>
References: <493483@nixpkgs.nixlore.dev> <493483.rc2850481076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493483#discussion_r2850498866
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -80,6 +81,13 @@ let
>  
>                wait.until_not(EC.title_contains("Set a strong password"))
>  
> +              wait.until_not(EC.title_contains("Join organization"))
> +
> +              # NOTE: When testing this locally, the extensions must not be installed, otherwise this screen does not appear

```suggestion
              # NOTE: When testing this locally, the Bitwarden browser extension must not be installed, otherwise this screen does not appear
```
