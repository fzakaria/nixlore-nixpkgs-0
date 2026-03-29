From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.conda-libmamba-solver: 25.11.0 -> 26.3.0
Date: Sun, 29 Mar 2026 06:09:35 +0000
Message-ID: <504619.patch.b6e51895c36c@nixpkgs.nixlore.dev>
In-Reply-To: <504619@nixpkgs.nixlore.dev>
References: <504619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504619/commits/b6e51895c36cdbac74f04e15c9e86ed1b786882e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-libmamba-solver/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/conda-libmamba-solver/default.nix b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
index 7220bb94f1aa..cef5704eedde 100644
--- a/pkgs/development/python-modules/conda-libmamba-solver/default.nix
+++ b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
@@ -12,7 +12,7 @@
 }:
 buildPythonPackage rec {
   pname = "conda-libmamba-solver";
-  version = "25.11.0";
+  version = "26.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "conda";
     repo = "conda-libmamba-solver";
     tag = version;
-    hash = "sha256-t4mwQ9nsduicT1sL1TQLbuCoS4r7K/GaXyBFOO+3/m8=";
+    hash = "sha256-yNn3zzQECTZxp2psDPDC/HrTN2oZPw53uTdy+/xGtdo=";
   };
 
   build-system = [
