From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.22-unstable-2026-11-07 -> 1.0.22-unstable-2026-11-26
Date: Thu, 03 Dec 2026 06:13:58 +0000
Message-ID: <596924.patch.8980d332b07e@nixpkgs.nixlore.dev>
In-Reply-To: <596924@nixpkgs.nixlore.dev>
References: <596924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596924/commits/8980d332b07e1f8a5ed34f2df110129902df84fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index a8f00292b970..e07994bb8508 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.22-unstable-2026-11-07";
+  version = "1.0.22-unstable-2026-11-26";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "1e1fcb9ac0faefd654797830139f7a1bffd40efd";
-    hash = "sha256-I0qSlYX6xg4rmBnbkdPykaUf7+v8uxtoAcr5OK+FInE=";
+    rev = "05de1ce8088d4281a6264800070baf4ddf17b6a4";
+    hash = "sha256-ls7hqyG5Cy4qsUZCar0Uai0HngyPTqMRA4I+zFAUbu4=";
   };
 
   outputs = [
