From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.22-unstable-2026-10-15 -> 1.0.22-unstable-2026-11-07
Date: Wed, 11 Nov 2026 04:40:05 +0000
Message-ID: <586553.patch.7381b4d97b23@nixpkgs.nixlore.dev>
In-Reply-To: <586553@nixpkgs.nixlore.dev>
References: <586553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586553/commits/7381b4d97b235266c13253049114e7d7ffe514c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index 7b4fe092ad96..a8f00292b970 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.22-unstable-2026-10-15";
+  version = "1.0.22-unstable-2026-11-07";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "dc7ca095739fe15abf8fdb6122f333da54cb7f7b";
-    hash = "sha256-krfwT/OFcxRGXMvnLSFPJqDUnfqygHGp0TSFHbpV0TA=";
+    rev = "1e1fcb9ac0faefd654797830139f7a1bffd40efd";
+    hash = "sha256-I0qSlYX6xg4rmBnbkdPykaUf7+v8uxtoAcr5OK+FInE=";
   };
 
   outputs = [
