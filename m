From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dleyna: 0.8.3 -> 0.8.5
Date: Tue, 23 Jun 2026 01:09:50 +0000
Message-ID: <534430.patch.9ddc596edb9b@nixpkgs.nixlore.dev>
In-Reply-To: <534430@nixpkgs.nixlore.dev>
References: <534430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534430/commits/9ddc596edb9bee49f41269f36556d2cc11bb8c2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dleyna/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dl/dleyna/package.nix b/pkgs/by-name/dl/dleyna/package.nix
index d40c9b89bbcd..20bf7ad2790c 100644
--- a/pkgs/by-name/dl/dleyna/package.nix
+++ b/pkgs/by-name/dl/dleyna/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dleyna";
-  version = "0.8.3";
+  version = "0.8.5";
 
   outputs = [
     "out"
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "dLeyna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ti4yF8sALpWyrdQTt/jVrMKQ4PLhakEi620fJNMxT0c=";
+    hash = "sha256-L5QL43G+RKL7dzgHJefNBWoxCMhOdbj5ZkiIOYYGYNI=";
   };
 
   nativeBuildInputs = [
