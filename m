From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tart: 2.36.0 -> 2.37.0
Date: Thu, 10 Sep 2026 13:17:50 +0000
Message-ID: <561912.patch.a0ef093c58fe@nixpkgs.nixlore.dev>
In-Reply-To: <561912@nixpkgs.nixlore.dev>
References: <561912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561912/commits/a0ef093c58fe79ee701a7d2682b12f16d73fdc75
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tart/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tart/package.nix b/pkgs/by-name/ta/tart/package.nix
index f43b6d263222..fe20a3ec15cc 100644
--- a/pkgs/by-name/ta/tart/package.nix
+++ b/pkgs/by-name/ta/tart/package.nix
@@ -14,11 +14,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.36.0";
+  version = "2.37.0";
 
   src = fetchurl {
     url = "https://github.com/openai/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
-    hash = "sha256-xyqKuNeKZJih5CaIsaHsbFEs5GyjWjo74TDD3hRAx+g=";
+    hash = "sha256-1TF1LE2tXUIUrH/1QM78JkffH8ojONQT08AXVPVLNWs=";
   };
   sourceRoot = ".";
 
