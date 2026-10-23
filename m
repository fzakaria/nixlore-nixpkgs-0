From: "lemonsterfy" <lemonsterfy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebtransport: 0.20.1 -> 0.21.0
Date: Fri, 23 Oct 2026 12:08:24 +0000
Message-ID: <577824.patch.04c91d261915@nixpkgs.nixlore.dev>
In-Reply-To: <577824@nixpkgs.nixlore.dev>
References: <577824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577824/commits/04c91d261915af138cf9dd8138b8e1bd8340cc2c
X-GitHub-Login: lemonsterfy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywebtransport/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywebtransport/default.nix b/pkgs/development/python-modules/pywebtransport/default.nix
index a2368efcb86b..431869413d04 100644
--- a/pkgs/development/python-modules/pywebtransport/default.nix
+++ b/pkgs/development/python-modules/pywebtransport/default.nix
@@ -14,20 +14,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywebtransport";
-  version = "0.20.1";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtransport";
     repo = "pywebtransport";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sgD5+yk6QpNVBXGfELavYNl9E0rBuk6TTH8BDwKzEng=";
+    hash = "sha256-Iii8TQM5rtz6Bv9iMflZdPDvh3UXpyu8RJSs8b6VFFc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     cargoRoot = "crates";
-    hash = "sha256-JgnXV1hRDvXJdIWYxFACsL4dNpyAnperTJZOQS2UT5A=";
+    hash = "sha256-ntuJEp75cZsurEwyDIRy7Tqsw+i3/FzbgazPmRy3+4k=";
   };
 
   build-system = with rustPlatform; [
