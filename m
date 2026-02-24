From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Tue, 24 Feb 2026 22:11:27 +0000
Message-ID: <488395.rc2849797804@nixpkgs.nixlore.dev>
In-Reply-To: <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2849797804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -273,6 +277,16 @@ in
> [...]
>  
> +      man.cache.generateAtRuntime = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to generate the manual page index caches at runtime using
> +          a systemd service. Note that this is currently only supported by the
> +          man-db module.

This should use our custom note syntax.

```
::: {.note}
:::
```
