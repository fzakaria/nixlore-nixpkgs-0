From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosonos: 0.1.9 -> 0.1.11
Date: Sun, 05 Apr 2026 23:52:51 +0000
Message-ID: <507111.patch.838fbcf769a4@nixpkgs.nixlore.dev>
In-Reply-To: <507111@nixpkgs.nixlore.dev>
References: <507111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507111/commits/838fbcf769a43d26e5c7b4c3e1bfdc1b14977a8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosonos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index ae3ca97a8b6d..85f7a6b783d4 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "aiosonos";
-  version = "0.1.9";
+  version = "0.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aiosonos";
     tag = version;
-    hash = "sha256-15zGeYspuWR5w1yGHXfXhmUeV4p+/jhXrnkZ98XW/LI=";
+    hash = "sha256-Vd0m96BdFGYslAW/yHYdA4BUo6X8v1eYt6Z9ABinCJU=";
   };
 
   postPatch = ''
