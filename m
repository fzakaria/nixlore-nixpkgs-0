From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.conan:_0.0.6_=E2=86=92_0.0.7?=
Date: Fri, 06 Mar 2026 10:15:50 +0000
Message-ID: <495941.rc2894961125@nixpkgs.nixlore.dev>
In-Reply-To: <495941.patch.a38dad75a928@nixpkgs.nixlore.dev>
References: <495941@nixpkgs.nixlore.dev> <495941.patch.a38dad75a928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495941#discussion_r2894961125
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conan/default.nix b/pkgs/development/ocaml-modules/conan/default.nix
> @@ -2,7 +2,7 @@
>    lib,
>    fetchurl,
>    buildDunePackage,
> -  version ? "0.0.6",
> +  version ? "0.0.7",

Why is this an input? If you change it you'll have to change the `src` anyway so at that point you can just `overrideAttrs` right?
