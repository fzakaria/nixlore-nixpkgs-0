From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coolname: 2.2.0 -> 3.0.1
Date: Sun, 01 Feb 2026 17:00:09 +0000
Message-ID: <485970.patch.6ad8b11ef868@nixpkgs.nixlore.dev>
In-Reply-To: <485970@nixpkgs.nixlore.dev>
References: <485970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485970/commits/6ad8b11ef86868406a7b6c1d2faad2644368d3bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coolname/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coolname/default.nix b/pkgs/development/python-modules/coolname/default.nix
index d83bc41ff415..55ce842f6bb5 100644
--- a/pkgs/development/python-modules/coolname/default.nix
+++ b/pkgs/development/python-modules/coolname/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "coolname";
-  version = "2.2.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alexanderlukanin13";
     repo = "coolname";
     tag = version;
-    hash = "sha256-6po9SJGVvOEoSSBtRsbbFE59APFrSkF7uQqaJA8ejoU=";
+    hash = "sha256-3rQAcaZOVrYvjoeu9ttodLZVuVgg85KduNOm2KgitnE=";
   };
 
   build-system = [
