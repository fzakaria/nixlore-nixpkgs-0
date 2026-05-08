From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix prelude builtins warnings
Date: Fri, 08 May 2026 16:20:45 +0000
Message-ID: <512909.rc3209935276@nixpkgs.nixlore.dev>
In-Reply-To: <512909.patch.aa81034c8afc@nixpkgs.nixlore.dev>
References: <512909@nixpkgs.nixlore.dev> <512909.patch.aa81034c8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512909#discussion_r3209935276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -13,7 +13,7 @@ let
>      elemAt
>      toJSON
>      toFile
> -    removeAttrs
> +

```suggestion
```
