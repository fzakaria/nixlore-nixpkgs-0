From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-ctags3: 1.5.0 -> 1.6.0
Date: Sat, 30 Aug 2025 02:20:37 +0000
Message-ID: <438488.patch.24cbb28fcf2d@nixpkgs.nixlore.dev>
In-Reply-To: <438488@nixpkgs.nixlore.dev>
References: <438488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438488/commits/24cbb28fcf2de376151235fe50103915efb47ac8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ctags3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ctags3/default.nix b/pkgs/development/python-modules/python-ctags3/default.nix
index 6cd18c5b97f0..3f00bbcd783a 100644
--- a/pkgs/development/python-modules/python-ctags3/default.nix
+++ b/pkgs/development/python-modules/python-ctags3/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "python-ctags3";
-  version = "1.5.0";
+  version = "1.6.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "universal-ctags";
     repo = "python-ctags3";
     rev = version;
-    hash = "sha256-XVsZckNVJ1H5q8FzqoVd1UWRw0zOygvRtb7arX9dwGE=";
+    hash = "sha256-x+kyCB05VtOPlenkK5vOTjxXR24d436JpGvSd07PIbA=";
   };
 
   nativeBuildInputs = [ cython ];
