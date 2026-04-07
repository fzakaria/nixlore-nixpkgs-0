From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfreshr: 1.2.0 -> 1.2.1
Date: Tue, 07 Apr 2026 12:50:14 +0000
Message-ID: <507595.patch.53c83a034465@nixpkgs.nixlore.dev>
In-Reply-To: <507595@nixpkgs.nixlore.dev>
References: <507595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507595/commits/53c83a0344651a1f4f8626bbea7d00301cc4bdcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfreshr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfreshr/default.nix b/pkgs/development/python-modules/pyfreshr/default.nix
index 355042617106..fe68d297bd20 100644
--- a/pkgs/development/python-modules/pyfreshr/default.nix
+++ b/pkgs/development/python-modules/pyfreshr/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfreshr";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
