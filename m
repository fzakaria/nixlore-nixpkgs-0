From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_06/13]_yaziPlugins.ouch:_0-unstable-2026-03-03_=E2=86=92?= =?utf-8?q?_0.7.1?=
Date: Thu, 20 Aug 2026 20:19:17 +0000
Message-ID: <554809.patch.face5d7f64a7@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809/commits/face5d7f64a7969cd7ea32a3e81a5279841a12c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/ndtoan96/ouch.yazi/compare/406ce6c13ec3a18d4872b8f64b62f4a530759b2c...8e70ec74efbec63c7d7db3b1e567b56763affc09
---
 pkgs/by-name/ya/yazi/plugins/ouch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
index e4b98366bba7..5a88ae55cbb4 100644
--- a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "ouch.yazi";
-  version = "0-unstable-2026-03-03";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "ndtoan96";
     repo = "ouch.yazi";
-    rev = "406ce6c13ec3a18d4872b8f64b62f4a530759b2c";
-    hash = "sha256-14x/bD0aD9hXONaqQD8Dt7rLBCMq7bkVLH6uCPOQ0C8=";
+    tag = "v0.7.1";
+    hash = "sha256-CSthsFIiIa81xHgs2Szoy9atRouRESHOPxUt/pOtvl0=";
   };
 
   meta = {
