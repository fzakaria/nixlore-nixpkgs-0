From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lzallright: 0.2.6 -> 0.3.0
Date: Wed, 14 Oct 2026 21:49:21 +0000
Message-ID: <574162.patch.dd111942b745@nixpkgs.nixlore.dev>
In-Reply-To: <574162@nixpkgs.nixlore.dev>
References: <574162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574162/commits/dd111942b7458f025ec1343db3b3cfd9db10c959
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lzallright/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lzallright/default.nix b/pkgs/development/python-modules/lzallright/default.nix
index 8105eea3964f..3428f5b13de7 100644
--- a/pkgs/development/python-modules/lzallright/default.nix
+++ b/pkgs/development/python-modules/lzallright/default.nix
@@ -10,18 +10,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lzallright";
-  version = "0.2.6";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "vlaci";
     repo = "lzallright";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bnGnx+CKcneBWd5tpYWxEPp5f3hvGxM+8QcD2NKX4Tw=";
+    hash = "sha256-AXJ4wsPaH/l31L4j/+g/HHJVGV5G0p4U0Dhe55aSvB4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-RxR1EFssGCp7etTdh56LSEfDQsx8uPrQTVqTsDVvkHo=";
+    hash = "sha256-DujRsarE8S56aN5eAPJsjvRSRCYRxboE5mzePVwcupI=";
   };
 
   pyproject = true;
