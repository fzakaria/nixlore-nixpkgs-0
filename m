From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Mon, 06 Apr 2026 17:56:49 +0000
Message-ID: <504293.rc3040846663@nixpkgs.nixlore.dev>
In-Reply-To: <504293.patch.f0595626ae67@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.patch.f0595626ae67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3040846663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -199,6 +238,10 @@ stdenv.mkDerivation (finalAttrs: {
>      touch _build/default/lib/.built
>    '';
>  
> +  preBuild = lib.optionalString npmToolingUsed /* sh */ ''

```suggestion
  preBuild = lib.optionalString npmToolingUsed /* bash */ ''
```
