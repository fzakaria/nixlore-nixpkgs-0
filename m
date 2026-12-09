From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-build-plantuml-plugin: 2.1.0 -> 2.1.1
Date: Wed, 09 Dec 2026 11:35:17 +0000
Message-ID: <599791.patch.d198963acf32@nixpkgs.nixlore.dev>
In-Reply-To: <599791@nixpkgs.nixlore.dev>
References: <599791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599791/commits/d198963acf32bd8d6a1fdf6898a2d8035732bac4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-build-plantuml-plugin/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix b/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix
index 0495c7c684ff..6edf68722c1e 100644
--- a/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-build-plantuml-plugin/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-build-plantuml";
-  version = "2.1.0";
+  version = "2.1.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "christo-ph";
     repo = "mkdocs_build_plantuml";
     tag = finalAttrs.version;
-    hash = "sha256-KTtZXeMZwbrx1M6Keu9BzT3GmarsVx9kEmn63rwHatI=";
+    hash = "sha256-JNA9k8FKibJ7KlVKD88xPn41hSkLtgU49rcHLIpdFhc=";
   };
 
   # There's only one substitution, no patch is needed.
