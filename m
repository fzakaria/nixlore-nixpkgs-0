From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ec2-metadata: 2.15.0 -> 2.16.0
Date: Tue, 09 Sep 2025 02:28:46 +0000
Message-ID: <441364.patch.4cb03b127f87@nixpkgs.nixlore.dev>
In-Reply-To: <441364@nixpkgs.nixlore.dev>
References: <441364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441364/commits/4cb03b127f8712cdb977f2b30adb005bff2cfa79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ec2-metadata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ec2-metadata/default.nix b/pkgs/development/python-modules/ec2-metadata/default.nix
index 48594a7d3be5..73534d210193 100644
--- a/pkgs/development/python-modules/ec2-metadata/default.nix
+++ b/pkgs/development/python-modules/ec2-metadata/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "ec2-metadata";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ec2_metadata";
     inherit version;
-    hash = "sha256-sGayaAkcpANp/dZEuQo07L/XgiW85vDiafC/nOOrG3U=";
+    hash = "sha256-1Ca89aIVQ+B57Ov+0qoSNuUIgaGJENcya2J9WGE3mD8=";
   };
 
   build-system = [
