From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy-pkuseg: 1.0.1 -> 1.0.2
Date: Tue, 27 Oct 2026 22:52:02 +0000
Message-ID: <579832.patch.e565102d8f40@nixpkgs.nixlore.dev>
In-Reply-To: <579832@nixpkgs.nixlore.dev>
References: <579832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579832/commits/e565102d8f40207ebd5159447745320ca95edffc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy-pkuseg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy-pkuseg/default.nix b/pkgs/development/python-modules/spacy-pkuseg/default.nix
index 42681ad3bea7..7fe0d201a575 100644
--- a/pkgs/development/python-modules/spacy-pkuseg/default.nix
+++ b/pkgs/development/python-modules/spacy-pkuseg/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "spacy-pkuseg";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "spacy_pkuseg";
-    hash = "sha256-tIB4d1r/80kUN1NE1W9wo37ARBiMyuzj9wgG/TIqR+s=";
+    hash = "sha256-IK6pquzp/LqOjylbVbRjv4DNkwA5qLYApRNG+nOlhpc=";
   };
 
   build-system = [
