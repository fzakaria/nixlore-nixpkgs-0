From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xapp: 3.0.4 -> 3.0.5
Date: Sat, 21 Nov 2026 19:25:53 +0000
Message-ID: <591429.patch.dc480d26005d@nixpkgs.nixlore.dev>
In-Reply-To: <591429@nixpkgs.nixlore.dev>
References: <591429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591429/commits/dc480d26005ddb545b1bbdb46ccdc0973b98f6da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index b6dcff68e065..aa046f75fcd2 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-xapp";
-  version = "3.0.4";
+  version = "3.0.5";
 
   pyproject = false;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "linuxmint";
     repo = "python3-xapp";
     rev = version;
-    hash = "sha256-sDK2ytQfJA3fCBrmf/WNI3jJqg1n0+EeQEJ7YEumf8Q=";
+    hash = "sha256-aHjWNGNMBlgMx9l5ifPD7RsxtTW52AEYYFBER90eLiM=";
   };
 
   nativeBuildInputs = [
