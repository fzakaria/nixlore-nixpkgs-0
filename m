From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lightwave2: 0.8.23 -> 0.9.0
Date: Sat, 04 Apr 2026 02:15:34 +0000
Message-ID: <506471.patch.53f2e36f8fcb@nixpkgs.nixlore.dev>
In-Reply-To: <506471@nixpkgs.nixlore.dev>
References: <506471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506471/commits/53f2e36f8fcbe252b8b1b91c8fe1778cf6c95ec1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lightwave2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lightwave2/default.nix b/pkgs/development/python-modules/lightwave2/default.nix
index 33304c21908c..38423fd7f0d7 100644
--- a/pkgs/development/python-modules/lightwave2/default.nix
+++ b/pkgs/development/python-modules/lightwave2/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "lightwave2";
-  version = "0.8.23";
+  version = "0.9.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-umhFqeX16c6o006MU9/9h4EnqcX7v8C5q3XjxYgi+xk=";
+    hash = "sha256-7NFzfUDIDa36VfOsqcaAx8AbWHftfwTyYr0hu6VyAtI=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
