From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Wed, 18 Feb 2026 15:27:22 +0000
Message-ID: <488395.rc2822908209@nixpkgs.nixlore.dev>
In-Reply-To: <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2822908209
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -273,6 +273,16 @@ in
> [...]
> +        default = false;
> +        description = ''
> +          Whether to generate the manual page index caches at runtime using
> +          a systemd service. Note that this is currently only supported by the
> +          man-db module.
> +        '';
> +      };
> +

Maybe it should even be:

```nix
  man.cache.enable
  man.cache.generateAtRuntime
```
