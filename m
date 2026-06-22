From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pocket-id: clarify 'secrets' option
Date: Mon, 22 Jun 2026 08:00:13 +0000
Message-ID: <533966.rc3450630057@nixpkgs.nixlore.dev>
In-Reply-To: <533966.patch.03495efb8b15@nixpkgs.nixlore.dev>
References: <533966@nixpkgs.nixlore.dev> <533966.patch.03495efb8b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533966#discussion_r3450630057
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
> @@ -70,10 +70,13 @@ in
> [...]
> +        Credentials which are loaded from the contents of the specified file paths.
> +
>          This can be used to securely store tokens and secrets outside of the world-readable Nix store.
>  
> -        See [PocketID environment variables](https://pocket-id.org/docs/configuration/environment-variables).
> +        See [PocketID environment variables](https://pocket-id.org/docs/configuration/environment-variables) (all with the `_FILE` suffix).
> +
> +        Accepts an attrset mapping from the variable name *without its `_KEY` suffix* to the path on disk.

```suggestion
        Accepts an attrset mapping from the variable name *without its `_FILE` suffix* to the path on disk.
```
