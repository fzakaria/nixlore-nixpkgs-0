From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twill: 3.3.1 -> 3.4.0
Date: Fri, 13 Nov 2026 10:53:10 +0000
Message-ID: <587605.patch.9a679849a068@nixpkgs.nixlore.dev>
In-Reply-To: <587605@nixpkgs.nixlore.dev>
References: <587605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587605/commits/9a679849a068b6420840a5843685f9199f60dfd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twill/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twill/default.nix b/pkgs/development/python-modules/twill/default.nix
index 487816e39467..4812825f6f78 100644
--- a/pkgs/development/python-modules/twill/default.nix
+++ b/pkgs/development/python-modules/twill/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "twill";
-  version = "3.3.1";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-/ZT5ntn7YMafrD9/rWaOvROKo+CGFKSldG9jjH/eR0Q=";
+    hash = "sha256-wG1py+No7OQ8dfM93EOalot6gdB9bN4DsLinfq74dcs=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
