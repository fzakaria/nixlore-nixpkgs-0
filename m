From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plover-stroke: 1.1.0 -> 1.1.0.dev0
Date: Tue, 05 May 2026 11:29:24 +0000
Message-ID: <516822.patch.625352b667e4@nixpkgs.nixlore.dev>
In-Reply-To: <516822@nixpkgs.nixlore.dev>
References: <516822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516822/commits/625352b667e433b89e2de53efc9ddfd47a6d2e15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plover-stroke/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix
index a97dfa33f5bd..a31988909b55 100644
--- a/pkgs/development/python-modules/plover-stroke/default.nix
+++ b/pkgs/development/python-modules/plover-stroke/default.nix
@@ -15,14 +15,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "plover-stroke";
-  version = "1.1.0";
+  version = "1.1.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstenoproject";
     repo = "plover_stroke";
     tag = finalAttrs.version;
-    hash = "sha256-A75OMzmEn0VmDAvmQCp6/7uptxzwWJTwsih3kWlYioA=";
+    hash = "sha256-R/q7xL2zU7RdywHEcXW2tYbu89bfgCxBrB9DAKFurPU=";
   };
 
   build-system = [ setuptools ];
