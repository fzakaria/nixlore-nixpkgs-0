From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.image: 1.5.33 -> 1.5.34
Date: Fri, 13 Nov 2026 13:58:42 +0000
Message-ID: <587690.patch.8f8c327ccf43@nixpkgs.nixlore.dev>
In-Reply-To: <587690@nixpkgs.nixlore.dev>
References: <587690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587690/commits/8f8c327ccf4311806a37f2af6b95b9cbfd09f639
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/image/default.nix b/pkgs/development/python-modules/image/default.nix
index f2b53e280dd8..5f1eaf8b7490 100644
--- a/pkgs/development/python-modules/image/default.nix
+++ b/pkgs/development/python-modules/image/default.nix
@@ -10,14 +10,14 @@
 
 let
   pname = "image";
-  version = "1.5.33";
+  version = "1.5.34";
 in
 buildPythonPackage rec {
   inherit pname version;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uqLgkXgnfapQ8i/W0dUex48ZwSaIkhy5q1gIdD8JcSY=";
+    hash = "sha256-OM5GpN1/IIH4d5gIRW/cxW7DST1Q5jb83gzDxtZWDko=";
   };
 
   pyproject = true;
