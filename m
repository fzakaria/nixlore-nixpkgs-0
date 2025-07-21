From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scim2-client: 0.5.1 -> 0.5.2
Date: Mon, 21 Jul 2025 23:18:38 +0000
Message-ID: <427267.patch.1691b9b9cd41@nixpkgs.nixlore.dev>
In-Reply-To: <427267@nixpkgs.nixlore.dev>
References: <427267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427267/commits/1691b9b9cd412a56f94c46b219998cb8ce9ca83e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-client/default.nix b/pkgs/development/python-modules/scim2-client/default.nix
index 47a056103ca8..27dd921289f1 100644
--- a/pkgs/development/python-modules/scim2-client/default.nix
+++ b/pkgs/development/python-modules/scim2-client/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-client";
-  version = "0.5.1";
+  version = "0.5.2";
 
   pyproject = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "scim2_client";
-    hash = "sha256-g2RR+Ruvjw88cGHcwEPoktTmB8VcWAPnea3BErS8JyI=";
+    hash = "sha256-viIriAFyfJVrJRr04GBD3dhaQ+iUVujigsx1ucSSeqA=";
   };
 
   build-system = [ hatchling ];
