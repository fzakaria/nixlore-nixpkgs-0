From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap: 2.17.0 -> 2.17.1
Date: Thu, 03 Dec 2026 21:20:08 +0000
Message-ID: <597214.patch.55eeafcc12be@nixpkgs.nixlore.dev>
In-Reply-To: <597214@nixpkgs.nixlore.dev>
References: <597214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597214/commits/55eeafcc12be0a240f3a587d93fea3fe97b8a41e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zap/package.nix b/pkgs/by-name/za/zap/package.nix
index 83af16ef821f..3f2715533b39 100644
--- a/pkgs/by-name/za/zap/package.nix
+++ b/pkgs/by-name/za/zap/package.nix
@@ -11,10 +11,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zap";
-  version = "2.17.0";
+  version = "2.17.1";
   src = fetchurl {
     url = "https://github.com/zaproxy/zaproxy/releases/download/v${finalAttrs.version}/ZAP_${finalAttrs.version}_Linux.tar.gz";
-    hash = "sha256-7+eZqqNifbaDtD8AycIQrqC3XADMjwoPBDTRK7Pd3lo=";
+    hash = "sha256-Qi71QkwpGm7XFUiU6D3z9Ob7rVEUZcDOrw/Eew6ySlg=";
   };
 
   desktopItems = [
