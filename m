From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pysam: 0.22.1-unstable-2024-10-30 -> 0.23.3
Date: Sun, 31 Aug 2025 10:09:32 +0000
Message-ID: <438849.patch.05f950d07b74@nixpkgs.nixlore.dev>
In-Reply-To: <438849@nixpkgs.nixlore.dev>
References: <438849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438849/commits/05f950d07b744af6299fd15094bd158825d516c7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: László Kupcsik <dev@biobits.be>
---
 pkgs/development/python-modules/pysam/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index cdabdace5294..2282c6e12a54 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -15,9 +15,9 @@
   zlib,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "pysam";
-  version = "0.22.1-unstable-2024-10-30";
+  version = "0.23.3";
   pyproject = true;
 
   # Fetching from GitHub instead of PyPi cause the 0.13 src release on PyPi is
@@ -26,8 +26,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "pysam-developers";
     repo = "pysam";
-    rev = "0eae5be21ac3ab3ac7aa770a3931e2977e37b909";
-    hash = "sha256-i8glYSpuCRNhNtK4i6eUrerz8daiMfY/YgDwgSuELbc=";
+    tag = "v${version}";
+    hash = "sha256-yOLnfuGQW+j0nHy4MRlwurZMpeRHTGmQ9eLmihcAGoQ=";
   };
 
   nativeBuildInputs = [
