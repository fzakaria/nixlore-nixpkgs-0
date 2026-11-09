From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pueblo: 0.1.0 -> 0.1.1
Date: Mon, 09 Nov 2026 10:49:30 +0000
Message-ID: <585380.patch.b0a951e4a5ae@nixpkgs.nixlore.dev>
In-Reply-To: <585380@nixpkgs.nixlore.dev>
References: <585380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585380/commits/b0a951e4a5ae11b7d15ee92bb238c91fc008af75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pueblo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pueblo/default.nix b/pkgs/development/python-modules/pueblo/default.nix
index c14261d3e058..69ec59e2118c 100644
--- a/pkgs/development/python-modules/pueblo/default.nix
+++ b/pkgs/development/python-modules/pueblo/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pueblo";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   # This tarball doesn't include tests unfortunately, and the GitHub tarball
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   # should work for us as well.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-21jTu9XEXXiYpVN1FKJeZR95L6XBKOdy9pXEmY8Qj4Q=";
+    hash = "sha256-TXs+eHNuo4cTho74M18W7PxHBotRDVeXljjT6GEbrdc=";
   };
 
   build-system = [
