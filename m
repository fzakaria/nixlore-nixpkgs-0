From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ld64:_fix_build_on_case=E2=80=90sensitive_store?= =?utf-8?q?s?=
Date: Sat, 16 Aug 2025 02:49:35 +0000
Message-ID: <429182.rc2280149939@nixpkgs.nixlore.dev>
In-Reply-To: <429182.rc2280148308@nixpkgs.nixlore.dev>
References: <429182@nixpkgs.nixlore.dev> <429182.rc2280148308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429182#discussion_r2280149939
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch b/pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch
> @@ -299,7 +299,7 @@ index 0000000..067a69c
>  +    install : true,
>  +    sources : [
>  +        configure_h,
> -+        'UnwindDump.cpp',
> ++        'unwinddump.cpp',

I asked him on Matrix at the time and he [asked me to do it in Nixpkgs](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$e-iaXPjZ0monjmPrfjQ9NhwPBtewvKFuLvIdyPhEm6U?via=nixos.org&via=matrix.org&via=nixos.dev) so that he could fold the changes back in on next rebase. Since he rebases the patch stack for new `ld64` versions (for which there is one pending), a GitHub PR wouldn’t quite work.
