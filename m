From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhdfe: 0.2.0 -> 0.2.1
Date: Sun, 25 Oct 2026 11:48:12 +0000
Message-ID: <578765.patch.971f49306421@nixpkgs.nixlore.dev>
In-Reply-To: <578765@nixpkgs.nixlore.dev>
References: <578765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578765/commits/971f493064214e298072f035dcbaf3783570f875
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhdfe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhdfe/default.nix b/pkgs/development/python-modules/pyhdfe/default.nix
index 6b887dceb83b..5b337ce80b71 100644
--- a/pkgs/development/python-modules/pyhdfe/default.nix
+++ b/pkgs/development/python-modules/pyhdfe/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyhdfe";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeffgortmaker";
     repo = "pyhdfe";
     tag = "v${version}";
-    hash = "sha256-UXVQHf4Nmq/zQZtPaLba4TShhpgPUBwPM+zCEa8qaKs=";
+    hash = "sha256-ug071o9tMtEWIIdNSNrOWm07Mt6L173aeUIpWBnDiNQ=";
   };
 
   build-system = [ setuptools ];
