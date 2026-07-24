From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.quixote: 3.7 -> 3.8
Date: Fri, 24 Jul 2026 11:21:18 +0000
Message-ID: <545203.patch.c8b84918f0fe@nixpkgs.nixlore.dev>
In-Reply-To: <545203@nixpkgs.nixlore.dev>
References: <545203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545203/commits/c8b84918f0febda9437d07d17451d83a66da000f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quixote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quixote/default.nix b/pkgs/development/python-modules/quixote/default.nix
index 2766dea3f998..02dce66b4444 100644
--- a/pkgs/development/python-modules/quixote/default.nix
+++ b/pkgs/development/python-modules/quixote/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "quixote";
-  version = "3.7";
+  version = "3.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-F4u50xz6sNwBIzgEglVnwKTKxguE6f1m9Y2DAUEJsGQ=";
+    hash = "sha256-+7RMcIG4J8CwyqY37BCaQNJlXgHTAYCda64IAMEdRjQ=";
   };
 
   build-system = [ setuptools ];
