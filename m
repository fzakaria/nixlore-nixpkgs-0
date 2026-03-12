From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.vegafusion: remove with lib
Date: Thu, 12 Mar 2026 13:20:34 +0000
Message-ID: <499258.patch.0c74ad7edb22@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/0c74ad7edb2273990d177b2dd6be417d89dbf9f1
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vegafusion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
index c53d97e00fdc..4344559ddc90 100644
--- a/pkgs/development/python-modules/vegafusion/default.nix
+++ b/pkgs/development/python-modules/vegafusion/default.nix
@@ -92,10 +92,10 @@ buildPythonPackage rec {
     "test_jupyter_widget"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Core tools for using VegaFusion from Python";
     homepage = "https://github.com/hex-inc/vegafusion";
     license = lib.licenses.bsd3;
-    maintainers = with maintainers; [ wariuccio ];
+    maintainers = with lib.maintainers; [ wariuccio ];
   };
 }
