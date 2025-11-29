From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ripe-atlas-sagan: 1.3.1 -> 2.0.1
Date: Sat, 29 Nov 2025 16:36:41 +0000
Message-ID: <466308.patch.12198f267d65@nixpkgs.nixlore.dev>
In-Reply-To: <466308@nixpkgs.nixlore.dev>
References: <466308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466308/commits/12198f267d658c4c45d1f695ecd6e68046615981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ripe-atlas-sagan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
index 55d3e6f91def..7e52e013a840 100644
--- a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "ripe-atlas-sagan";
-  version = "1.3.1";
+  version = "2.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "RIPE-NCC";
     repo = "ripe-atlas-sagan";
     rev = "v${version}";
-    hash = "sha256-xIBIKsQvDmVBa/C8/7Wr3WKeepHaGhoXlgatXSUtWLA=";
+    hash = "sha256-wCfH4UNUvRmiXKf2a+2LAy+5KVMDL45i48DEp5L3yXw=";
   };
 
   propagatedBuildInputs = [
