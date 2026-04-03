From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Fri, 03 Apr 2026 14:23:59 +0000
Message-ID: <504293.rc3033067567@nixpkgs.nixlore.dev>
In-Reply-To: <504293.patch.f0595626ae67@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.patch.f0595626ae67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3033067567
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            applyPatches {
> +              inherit (finalAttrs) src patches;
> +              name = "${finalAttrs.pname}-${finalAttrs.version}-patched";
> +            };
> +        hash = "sha256-MTyoc8ozrCi3W0CXmxyLpyU8v+vlUjcbLnv/1ev/Qqo=";
> +      })
> +    else
> +      null;

I understand your concern of jQuery being unnecessary, but I would rather ship jQuery than this...
