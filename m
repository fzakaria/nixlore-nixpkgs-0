From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daktari: 0.0.353 -> 0.0.354
Date: Sat, 12 Sep 2026 15:30:23 +0000
Message-ID: <562621.patch.f5656b0218df@nixpkgs.nixlore.dev>
In-Reply-To: <562621@nixpkgs.nixlore.dev>
References: <562621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562621/commits/f5656b0218df59cd59994f27b568ed32b5514f61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daktari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
index 57df71b2be52..195ad9d65f03 100644
--- a/pkgs/by-name/da/daktari/package.nix
+++ b/pkgs/by-name/da/daktari/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "daktari";
-  version = "0.0.353";
+  version = "0.0.354";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "genio-learn";
     repo = "daktari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gVch0gfuUd6/33z6KK7hTHOjG0rPaBThruqMLHf+2PA=";
+    hash = "sha256-U4IJab6/jjl3oySC7FXy08qWUFTSFQWghXvpB2dfT7g=";
   };
 
   patches = [ ./optional-pyclip.patch ];
