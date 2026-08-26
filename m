From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pytenable: add arrow
Date: Wed, 26 Aug 2026 12:39:59 +0000
Message-ID: <556725.patch.c6f8c197b76d@nixpkgs.nixlore.dev>
In-Reply-To: <556725@nixpkgs.nixlore.dev>
References: <556725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556725/commits/c6f8c197b76de3005f43402feb4c7d08eb19b09d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytenable/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index 6bc46f1002c9..54ae46e4aa26 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  arrow,
   buildPythonPackage,
   cryptography,
   defusedxml,
@@ -46,6 +47,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   dependencies = [
+    arrow
     cryptography
     defusedxml
     gql
