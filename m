From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 2.4.0 -> 2.5.0
Date: Sun, 06 Dec 2026 20:05:10 +0000
Message-ID: <598432.patch.69dcea0a9ffc@nixpkgs.nixlore.dev>
In-Reply-To: <598432@nixpkgs.nixlore.dev>
References: <598432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598432/commits/69dcea0a9ffc1c6ef84238258ccf9a580f42bbd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 3297aa90f6b8..87c7dbfc0622 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.4.0";
+  version = "2.5.0";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nYZXAqpcitanRuD4uKcNzjrB03wWE4x9VGoiZTVyER4=";
+    hash = "sha256-YLsak94foZzeaSNvaCo/I9lnlxtqeyOGV65BMYhiCVk=";
   };
 
-  cargoHash = "sha256-HgMSqf+HxnNi2khdHOq9grCp/UJbJkVfbGCnv1JRwO8=";
+  cargoHash = "sha256-wMABNVIzyMgx1hhpiPd2dRTI8G8xWeIzwjli28DFFq0=";
 
   nativeBuildInputs = [ pkg-config ];
 
