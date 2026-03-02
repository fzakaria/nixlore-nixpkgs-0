From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.trl: 0.27.0 -> 0.29.0
Date: Mon, 02 Mar 2026 20:55:03 +0000
Message-ID: <495958.patch.d9156b18f29a@nixpkgs.nixlore.dev>
In-Reply-To: <495958@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958/commits/d9156b18f29a047d5fc46499cd23e71d83f9e3df
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
index 3a9e73c30233..3ebc7cdda0e7 100644
--- a/pkgs/development/python-modules/trl/default.nix
+++ b/pkgs/development/python-modules/trl/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "trl";
-  version = "0.27.0";
+  version = "0.29.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "trl";
     tag = "v${version}";
-    hash = "sha256-NEvIWrirHqcLJpyA894NgNFPn/Svg+ND/xDMIRHW8d0=";
+    hash = "sha256-/pI+a7Dq8n89t83rm7zL08yLyr+GPogr7SZWMxtHL74=";
   };
 
   build-system = [
