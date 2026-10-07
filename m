From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glcontext: 3.0.0 -> 3.1.0
Date: Wed, 07 Oct 2026 17:42:11 +0000
Message-ID: <571444.patch.061930cf7942@nixpkgs.nixlore.dev>
In-Reply-To: <571444@nixpkgs.nixlore.dev>
References: <571444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571444/commits/061930cf7942d95ba9245e5d6bad4e33dcbadf5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glcontext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glcontext/default.nix b/pkgs/development/python-modules/glcontext/default.nix
index 39cde68b8c6b..e46b505ece16 100644
--- a/pkgs/development/python-modules/glcontext/default.nix
+++ b/pkgs/development/python-modules/glcontext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "glcontext";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "glcontext";
     tag = version;
-    hash = "sha256-GC2sb6xQjg99xLcXSynLOOyyqNwCHZwZqrs9RZh99pY=";
+    hash = "sha256-9Tib0srQDm40ERDRGYFuaSEA9+sdUECWILtBWmZccOQ=";
   };
 
   build-system = [ setuptools ];
