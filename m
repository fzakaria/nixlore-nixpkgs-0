From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daktari: 0.0.354 -> 0.0.355
Date: Tue, 22 Sep 2026 15:56:22 +0000
Message-ID: <565903.patch.9524f83d3958@nixpkgs.nixlore.dev>
In-Reply-To: <565903@nixpkgs.nixlore.dev>
References: <565903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565903/commits/9524f83d39580913deee30d552b542a48f3dd831
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daktari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
index 195ad9d65f03..714550cc035d 100644
--- a/pkgs/by-name/da/daktari/package.nix
+++ b/pkgs/by-name/da/daktari/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "daktari";
-  version = "0.0.354";
+  version = "0.0.355";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "genio-learn";
     repo = "daktari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U4IJab6/jjl3oySC7FXy08qWUFTSFQWghXvpB2dfT7g=";
+    hash = "sha256-ewLbtJGzHlqaCfxAvmnWFOqxCPkxa6uGRBVmuTnhWAc=";
   };
 
   patches = [ ./optional-pyclip.patch ];
