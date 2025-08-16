From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ld64:_fix_build_on_case=E2=80=90sensitive_store?= =?utf-8?q?s?=
Date: Sat, 16 Aug 2025 02:43:11 +0000
Message-ID: <429182.rc2280148308@nixpkgs.nixlore.dev>
In-Reply-To: <429182.patch.5853cc29013f@nixpkgs.nixlore.dev>
References: <429182@nixpkgs.nixlore.dev> <429182.patch.5853cc29013f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429182#discussion_r2280148308
X-GitHub-Login: SuperSandro2000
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

We should probably PR that to @reckenrode so that it isn't undone the next time the patches are exported https://github.com/reckenrode/ld64/blob/ld64-951.9-nixpkgs/src/other/meson.build#L72
