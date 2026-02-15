From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.find-libpython: 0.4.1 -> 0.5.1
Date: Sun, 15 Feb 2026 15:17:09 +0000
Message-ID: <490711.patch.b3c04ec3c523@nixpkgs.nixlore.dev>
In-Reply-To: <490711@nixpkgs.nixlore.dev>
References: <490711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490711/commits/b3c04ec3c5238c85ed89b1b5ee5e7f8d26bbcd20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/find-libpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/find-libpython/default.nix b/pkgs/development/python-modules/find-libpython/default.nix
index dfbc8e3043ad..e7ae593e9e4c 100644
--- a/pkgs/development/python-modules/find-libpython/default.nix
+++ b/pkgs/development/python-modules/find-libpython/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "find-libpython";
-  version = "0.4.1";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ktbarrett";
     repo = "find_libpython";
     tag = "v${version}";
-    hash = "sha256-6VRUkRACtZt8n2VT5MwxZ51/ep+Lt/jmEGyfI1zseJw=";
+    hash = "sha256-g2Gl+usa1mJMvvumynnoy/ckFTSrFA57o339t2j9lWQ=";
   };
 
   build-system = [
