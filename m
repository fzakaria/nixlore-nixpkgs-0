From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioftp: 0.27.2 -> 0.28.0
Date: Sat, 08 Aug 2026 21:54:52 +0000
Message-ID: <550617.patch.0fa14b149bac@nixpkgs.nixlore.dev>
In-Reply-To: <550617@nixpkgs.nixlore.dev>
References: <550617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550617/commits/0fa14b149bac798c1172dff57ba6fa64775821cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioftp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioftp/default.nix b/pkgs/development/python-modules/aioftp/default.nix
index 2f367416fbbf..a5485971095d 100644
--- a/pkgs/development/python-modules/aioftp/default.nix
+++ b/pkgs/development/python-modules/aioftp/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioftp";
-  version = "0.27.2";
+  version = "0.28.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-fASMMiAIF5bFmDKm/Z/Y+tl+POwSpQvjq8zy3LvrJho=";
+    hash = "sha256-MR9m6f9yYFX3PnR2T7YuCXq4Btoxd8E/E1bI5+r5pl0=";
   };
 
   build-system = [ setuptools ];
