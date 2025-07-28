From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ld64:_fix_build_on_case=E2=80=90sensitive_stores?=
Date: Mon, 28 Jul 2025 20:18:28 +0000
Message-ID: <429182.patch.5853cc29013f@nixpkgs.nixlore.dev>
In-Reply-To: <429182@nixpkgs.nixlore.dev>
References: <429182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429182/commits/5853cc29013ff0beec176ed68f42c8d8c51e1229
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch b/pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch
index c03f5f5a2fb2..70756685c2f7 100644
--- a/pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch
+++ b/pkgs/by-name/ld/ld64/patches/0006-Add-Meson-build-system.patch
@@ -299,7 +299,7 @@ index 0000000..067a69c
 +    install : true,
 +    sources : [
 +        configure_h,
-+        'UnwindDump.cpp',
++        'unwinddump.cpp',
 +    ],
 +)
 +install_man(meson.global_source_root() / 'doc/man/man1/unwinddump.1')
