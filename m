From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodes: 2.21.1 -> 3.3.0
Date: Thu, 16 Apr 2026 22:36:26 +0000
Message-ID: <510729.patch.c4b348fb2f1f@nixpkgs.nixlore.dev>
In-Reply-To: <510729@nixpkgs.nixlore.dev>
References: <510729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510729/commits/c4b348fb2f1f53a8c33248d7b5aae0f9a01044da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodes/default.nix b/pkgs/development/python-modules/pymodes/default.nix
index 60e4f163cfef..c703e481f8d0 100644
--- a/pkgs/development/python-modules/pymodes/default.nix
+++ b/pkgs/development/python-modules/pymodes/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pymodes";
-  version = "2.21.1";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "junzis";
     repo = "pyModeS";
     tag = "v${version}";
-    hash = "sha256-Tla5hJ7J/3R4r4fTQMUIpY+QGvLRuNMZfWU0RsAiuk0=";
+    hash = "sha256-oFaNWLYuF2RubAk1PT0oqmkaq/aUxITil7Q/tydMbOw=";
   };
 
   build-system = [
