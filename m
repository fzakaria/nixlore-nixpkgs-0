From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scdl: 3.0.1 -> 3.0.4
Date: Sat, 03 Jan 2026 22:08:39 +0000
Message-ID: <476720.patch.79dbc73302b0@nixpkgs.nixlore.dev>
In-Reply-To: <476720@nixpkgs.nixlore.dev>
References: <476720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476720/commits/79dbc73302b041d3379dfaf2688c2942ea6ac035
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scdl-org/scdl/compare/v3.0.1...v3.0.4
---
 pkgs/by-name/sc/scdl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
index 2d73b6884c35..9dc31eb0a0e7 100644
--- a/pkgs/by-name/sc/scdl/package.nix
+++ b/pkgs/by-name/sc/scdl/package.nix
@@ -7,17 +7,18 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "scdl";
-  version = "3.0.1";
+  version = "3.0.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-cbNXSMH4UpRyG7U5Csu3ITtS7vp3xM/yVdyYReLcHIU=";
+    hash = "sha256-r7cvsoKTWE0W/pbjmbaGqra9+qb1MDxf2B5C/rdrCdU=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
+    curl-cffi
     docopt-ng
     mutagen
     soundcloud-v2
