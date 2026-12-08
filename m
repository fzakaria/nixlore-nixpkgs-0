From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optimum: 2.3.0 -> 2.3.1
Date: Tue, 08 Dec 2026 11:18:48 +0000
Message-ID: <599198.patch.3c6c901fcccc@nixpkgs.nixlore.dev>
In-Reply-To: <599198@nixpkgs.nixlore.dev>
References: <599198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599198/commits/3c6c901fcccc1b91b3690291ffd13ba3f70c1c92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optimum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
index fcb417a251af..c5e681eadd16 100644
--- a/pkgs/development/python-modules/optimum/default.nix
+++ b/pkgs/development/python-modules/optimum/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "optimum";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "optimum";
     tag = "v${version}";
-    hash = "sha256-NBMo0oTKRVkYZMJ0lfDiLiehMjvlthrQbmFHfX8fFJY=";
+    hash = "sha256-YbywzIB8qbjBOEk/RUfFtieQdZLJbBwY7lyLqIK175I=";
   };
 
   build-system = [ setuptools ];
