From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phart: 2.1.0 -> 2.3.1
Date: Mon, 07 Dec 2026 12:49:35 +0000
Message-ID: <598752.patch.d472aef013b3@nixpkgs.nixlore.dev>
In-Reply-To: <598752@nixpkgs.nixlore.dev>
References: <598752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598752/commits/d472aef013b38d0ca3a8f2279761d01da4f7cfcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index 3b0dbc6d937b..2e3c25adc809 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phart";
-  version = "2.1.0";
+  version = "2.3.1";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-t9hna8eZReHKtho/mniLOVgG1j5sRYFDGD3on2v3x2M=";
+    hash = "sha256-0FOyHczynv/l4QSHF0zcvma4CDtbvY5k0m9KmfjIZQY=";
   };
 
   pyproject = true;
