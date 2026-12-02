From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xapp: 3.0.5 -> 3.0.6
Date: Wed, 02 Dec 2026 01:05:52 +0000
Message-ID: <596364.patch.706e38db8684@nixpkgs.nixlore.dev>
In-Reply-To: <596364@nixpkgs.nixlore.dev>
References: <596364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596364/commits/706e38db86841d33b631e987514f0179b86f4f29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index aa046f75fcd2..a453a90ac08e 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-xapp";
-  version = "3.0.5";
+  version = "3.0.6";
 
   pyproject = false;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "linuxmint";
     repo = "python3-xapp";
     rev = version;
-    hash = "sha256-aHjWNGNMBlgMx9l5ifPD7RsxtTW52AEYYFBER90eLiM=";
+    hash = "sha256-+JnoNUSZqmB7IsswNxEWlFSLXNtmIQKUd0RT/ylOsmI=";
   };
 
   nativeBuildInputs = [
