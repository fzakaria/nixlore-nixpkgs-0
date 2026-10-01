From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] constrict: 26.2 -> 26.4
Date: Thu, 01 Oct 2026 19:46:40 +0000
Message-ID: <569148.patch.45d0cb1f8200@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/45d0cb1f820006c1dbb90184b30b086786a02d29
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.gnome.org/World/Constrict/-/compare/26.2...26.4
---
 pkgs/by-name/co/constrict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
index fe5c9a0ef8e9..1fcd49ff7f20 100644
--- a/pkgs/by-name/co/constrict/package.nix
+++ b/pkgs/by-name/co/constrict/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "constrict";
-  version = "26.2";
+  version = "26.4";
   pyproject = false; # Built with meson
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "Constrict";
     tag = finalAttrs.version;
-    hash = "sha256-SkfutiBi0Y7gNx5PyTaSzVw/5rU/0ULxbtf2606i2wA=";
+    hash = "sha256-UYdWPjwemqhGGk+GfTzPc2IpVdCCNerbXnwx31rmZIg=";
   };
 
   nativeBuildInputs = [
