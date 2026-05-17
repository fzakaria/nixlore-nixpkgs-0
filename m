From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] spidermonkey: pin to python 3.13
Date: Sun, 17 May 2026 21:11:11 +0000
Message-ID: <521373.patch.3043c255b3f6@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/3043c255b3f63d82df004cc8fa29b6a19013fbf1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AttributeError: module 'ast' has no attribute 'Str'
---
 pkgs/development/interpreters/spidermonkey/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index dd4bfcb45b7d..29b381e77476 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -15,7 +15,7 @@
   m4,
   perl,
   pkg-config,
-  python3,
+  python313,
   rust-cbindgen,
   rustPlatform,
   rustc,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     m4
     perl
     pkg-config
-    python3
+    python313
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
