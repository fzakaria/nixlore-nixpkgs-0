From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glean-parser: 20.2.0 -> 22.1.1
Date: Sun, 01 Nov 2026 18:29:19 +0000
Message-ID: <581872.patch.f88c04b0d0fb@nixpkgs.nixlore.dev>
In-Reply-To: <581872@nixpkgs.nixlore.dev>
References: <581872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581872/commits/f88c04b0d0fb830dc124235c0aeb8154fc11dcb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glean-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
index 7322ef8bb777..02d87df22639 100644
--- a/pkgs/development/python-modules/glean-parser/default.nix
+++ b/pkgs/development/python-modules/glean-parser/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "glean-parser";
-  version = "20.2.0";
+  version = "22.1.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "glean_parser";
     inherit version;
-    hash = "sha256-CP7Dh8XSpoOkMVLWmUIAlG5vBpc8yQW3yHYX+y1XsMU=";
+    hash = "sha256-lfFNHMELpwAGp913m80fyLGt7AqOsAfy1b26jUeBR/k=";
   };
 
   build-system = [
