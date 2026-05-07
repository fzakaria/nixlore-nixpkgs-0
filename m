From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Thu, 07 May 2026 23:25:35 +0000
Message-ID: <516038.rc3205242124@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r3205242124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom-service/package.nix b/pkgs/by-name/re/retrom-service/package.nix
> @@ -0,0 +1,98 @@
> +{
> +  lib,
> +  pkg-config,
> +  rustPlatform,
> +  pnpmConfigHook,
> +  pnpm_10, # used in upstream build toolchain
> +  nodejs_24, # used in upstream build toolchain
> +  faketty, # nx requires a TTY, see https://github.com/nrwl/nx/issues/22445

```suggestion
  pnpm_10,
  nodejs_24,
  faketty,
```
this is not the place for code comments and some of them are also not that relevant
