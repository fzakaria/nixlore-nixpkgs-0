From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 02:50:03 +0000
Message-ID: <487711.rc2791179389@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2791179389
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/hooks/default.nix b/pkgs/development/tools/electron/hooks/default.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  stdenv,
> +  makeSetupHook,
> +  replaceVars,
> +  targetPackages,
> +  makeWrapper,

fixes eval

```suggestion
  makeBinaryWrapper,
```
