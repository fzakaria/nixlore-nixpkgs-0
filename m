From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleur: init at 0.0.7
Date: Fri, 08 May 2026 15:41:35 +0000
Message-ID: <518042.rc3209731030@nixpkgs.nixlore.dev>
In-Reply-To: <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
References: <518042@nixpkgs.nixlore.dev> <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518042#discussion_r3209731030
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  pkgs,

```suggestion
pkg-config,
openssl,
```
no need to use `pkgs` here, since this file will be called using `callPackage`. instead add `pkg-config` and `openssl` here
