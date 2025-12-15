From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] python3Packages.tracing: switch src to debian.mcc.ac.uk, remove 404 homepage
Date: Mon, 15 Dec 2025 23:15:40 +0000
Message-ID: <471180.patch.579de9cba9a4@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/579de9cba9a4a95a3913d6915d2eca3c10720a82
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tracing/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tracing/default.nix b/pkgs/development/python-modules/tracing/default.nix
index 5628f0cfd5a6..5f9ebdba19bf 100644
--- a/pkgs/development/python-modules/tracing/default.nix
+++ b/pkgs/development/python-modules/tracing/default.nix
@@ -11,8 +11,8 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchurl {
-    url = "http://code.liw.fi/debian/pool/main/p/python-tracing/python-tracing_${version}.orig.tar.gz";
-    sha256 = "1l4ybj5rvrrcxf8csyq7qx52izybd502pmx70zxp46gxqm60d2l0";
+    url = "http://archive.debian.org/debian/pool/main/p/python-tracing/python-tracing_${version}.orig.tar.gz";
+    hash = "sha256-Mx8pvaE/HgLYfjcX9BeiRqUKdHNRjt57ZC/Zm35vhW4";
   };
 
   buildInputs = [ sphinx ];
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    homepage = "https://liw.fi/tracing/";
+    # homepage was "https://liw.fi/tracing/", but is now a 404
     description = "Python debug logging helper";
     license = lib.licenses.gpl3;
     maintainers = [ ];
