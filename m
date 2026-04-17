From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editorconfig-core-c: 0.12.9 -> 0.12.11
Date: Fri, 17 Apr 2026 05:17:44 +0000
Message-ID: <510786.patch.acc8ee354507@nixpkgs.nixlore.dev>
In-Reply-To: <510786@nixpkgs.nixlore.dev>
References: <510786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510786/commits/acc8ee3545079a45a32787af95e19b76f1263b9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editorconfig-core-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/editorconfig-core-c/package.nix b/pkgs/by-name/ed/editorconfig-core-c/package.nix
index bbad13fdb5de..c2de77a421e9 100644
--- a/pkgs/by-name/ed/editorconfig-core-c/package.nix
+++ b/pkgs/by-name/ed/editorconfig-core-c/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "editorconfig-core-c";
-  version = "0.12.9";
+  version = "0.12.11";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "editorconfig";
     repo = "editorconfig-core-c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-myJNJxKwgmgm+P2MqnYmW8OC0oYcInL+Suyf/xwX9xo=";
+    hash = "sha256-BLx04SGcfkSFR3GfcZGDle1RVvC9M0juTmpnxxMlDGk=";
     fetchSubmodules = true;
   };
 
