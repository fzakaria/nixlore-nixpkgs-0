From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybigwig: 0.3.26 -> 0.3.28
Date: Fri, 16 Oct 2026 04:31:27 +0000
Message-ID: <574700.patch.b2499e2ae963@nixpkgs.nixlore.dev>
In-Reply-To: <574700@nixpkgs.nixlore.dev>
References: <574700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574700/commits/b2499e2ae9630da57b3d8ae5486f7d4a8fce1c1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybigwig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
index 8a5fddb32061..b6518e8f3e50 100644
--- a/pkgs/development/python-modules/pybigwig/default.nix
+++ b/pkgs/development/python-modules/pybigwig/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pybigwig";
-  version = "0.3.26";
+  version = "0.3.28";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deeptools";
     repo = "pyBigWig";
     tag = version;
-    hash = "sha256-JQ1A4wY1EwTXeSOeXy3YzLv45mdHUngjk01bf7slAzw=";
+    hash = "sha256-iVyr9rMpTHjumCjBsXWT7e5IkyJitKx4jD4dRJafRkw=";
   };
 
   buildInputs = [ zlib ];
