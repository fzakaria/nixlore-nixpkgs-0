From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.r2pipe: 1.9.8 -> 2.1.0
Date: Tue, 10 Mar 2026 00:31:00 +0000
Message-ID: <498398.patch.fcade1c4b992@nixpkgs.nixlore.dev>
In-Reply-To: <498398@nixpkgs.nixlore.dev>
References: <498398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498398/commits/fcade1c4b992e2d4b8d8a72ba577e23d7f1ad6a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/r2pipe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/r2pipe/default.nix b/pkgs/development/python-modules/r2pipe/default.nix
index c94640c0a482..fa6d067644eb 100644
--- a/pkgs/development/python-modules/r2pipe/default.nix
+++ b/pkgs/development/python-modules/r2pipe/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "r2pipe";
-  version = "1.9.8";
+  version = "2.1.0";
   format = "setuptools";
 
   postPatch =
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-h6w6ac1kZuMwNku0eZW/ScKoeq2vZJe5zX/dnc8kwd8=";
+    hash = "sha256-fc+hT8NDbg7Ih7A5fa9MjXiCoDIKMz+9xqo3l/oakpo=";
   };
 
   # Tiny sanity check to make sure r2pipe finds radare2 (since r2pipe doesn't
