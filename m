From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotas: 2026.8 -> 2026.10
Date: Sun, 29 Nov 2026 08:30:42 +0000
Message-ID: <594942.patch.8dffb3579cce@nixpkgs.nixlore.dev>
In-Reply-To: <594942@nixpkgs.nixlore.dev>
References: <594942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594942/commits/8dffb3579cce90e58c3f834334044e5044387560
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/iotas/-/compare/2026.8...2026.10

Changelog: https://gitlab.gnome.org/World/iotas/-/blob/2026.10/CHANGELOG.md
---
 pkgs/by-name/io/iotas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
index 55ecc2ce05f5..f5a0506f4820 100644
--- a/pkgs/by-name/io/iotas/package.nix
+++ b/pkgs/by-name/io/iotas/package.nix
@@ -21,7 +21,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "iotas";
-  version = "2026.8";
+  version = "2026.10";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "iotas";
     tag = finalAttrs.version;
-    hash = "sha256-qzJvo2Qi85thuzs1rbdFwAJ7VvJEN8H0lcFMro/mRI4=";
+    hash = "sha256-DrVXCBImlrCgsl6coJP8SFC0h6CKPAlL6dXKc0/F5YY=";
   };
 
   nativeBuildInputs = [
