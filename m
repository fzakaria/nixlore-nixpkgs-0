From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-mermaid: 1.0.0 -> 1.2.3
Date: Wed, 26 Nov 2025 00:51:30 +0000
Message-ID: <465113.patch.9f68db6be0e2@nixpkgs.nixlore.dev>
In-Reply-To: <465113@nixpkgs.nixlore.dev>
References: <465113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465113/commits/9f68db6be0e2465038edce15ee753007224741fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-mermaid/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
index 3cd42a0b9ebb..8c8679f3a17a 100644
--- a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
@@ -9,13 +9,13 @@
 }:
 buildPythonPackage rec {
   pname = "sphinxcontrib-mermaid";
-  version = "1.0.0";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "sphinxcontrib_mermaid";
-    hash = "sha256-Loq2fT4eKBZmP5NH0Cao3uSoWKzdStMt0cgIiT24gUY=";
+    hash = "sha256-NYaZ0OySTvZ5tBhz2e3ZfQdzRG2vl2DHXhjcCt/ZE3E=";
   };
 
   build-system = [ setuptools ];
