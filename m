From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saucectl: 0.214.0 -> 0.215.0
Date: Sun, 20 Sep 2026 14:07:44 +0000
Message-ID: <565245.patch.504410b81984@nixpkgs.nixlore.dev>
In-Reply-To: <565245@nixpkgs.nixlore.dev>
References: <565245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565245/commits/504410b819845a087e2738552f6b1a5db3ae84cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saucectl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saucectl/package.nix b/pkgs/by-name/sa/saucectl/package.nix
index 8d31c1bc8ddb..241cb9857dcc 100644
--- a/pkgs/by-name/sa/saucectl/package.nix
+++ b/pkgs/by-name/sa/saucectl/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "saucectl";
-  version = "0.214.0";
+  version = "0.215.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "saucelabs";
     repo = "saucectl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xMWNuVDXcg0AXa6x8HujOImTWzDT5YU770Eib7GuD18=";
+    hash = "sha256-7FM4qzzp98XJ9xeeIbdZ+GsU225YECb5erg0P6ezdiA=";
   };
 
   ldflags = [
