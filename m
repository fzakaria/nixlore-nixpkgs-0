From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plum-py: 0.8.6 -> 0.8.7
Date: Wed, 08 Jul 2026 06:12:23 +0000
Message-ID: <539473.patch.684f983b1341@nixpkgs.nixlore.dev>
In-Reply-To: <539473@nixpkgs.nixlore.dev>
References: <539473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539473/commits/684f983b1341385f21c6e7e031cee994de61b052
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plum-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
index 4d099fd594d3..44a48355705f 100644
--- a/pkgs/development/python-modules/plum-py/default.nix
+++ b/pkgs/development/python-modules/plum-py/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "plum-py";
-  version = "0.8.6";
+  version = "0.8.7";
   format = "setuptools";
 
   src = fetchFromGitLab {
     owner = "dangass";
     repo = "plum";
     tag = version;
-    hash = "sha256-gZSRqijKdjqOZe1+4aeycpCPsh6HC5sRbyVjgK+g4wM=";
+    hash = "sha256-q9UNRZYBLBm0mf/r3cktGnGG9LzmTDrSVgXDgGDBMok=";
   };
 
   postPatch = ''
