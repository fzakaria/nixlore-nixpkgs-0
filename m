From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace Cyrillic characters with Latin
Date: Fri, 14 Nov 2025 13:35:50 +0000
Message-ID: <461580.patch.66f490f4b94b@nixpkgs.nixlore.dev>
In-Reply-To: <461580@nixpkgs.nixlore.dev>
References: <461580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461580/commits/66f490f4b94b6345869037174d8ad6468743cc90
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 pkgs/by-name/go/gobetween/package.nix                | 2 +-
 pkgs/development/python-modules/dkimpy/default.nix   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index aa18102fd766..54cf523f4df0 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1089,7 +1089,7 @@ in
                   example = "1:2:2";
                   description = ''
                     The levels parameter defines structure of subdirectories in cache: from
-                    1 to 3, each level accepts values 1 or 2. Сan be used any combination of
+                    1 to 3, each level accepts values 1 or 2. Can be used any combination of
                     1 and 2 in these formats: x, x:x and x:x:x.
                   '';
                 };
diff --git a/pkgs/by-name/go/gobetween/package.nix b/pkgs/by-name/go/gobetween/package.nix
index 27f5eb3f04b7..cf09b66eab09 100644
--- a/pkgs/by-name/go/gobetween/package.nix
+++ b/pkgs/by-name/go/gobetween/package.nix
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
   '';
 
   meta = {
-    description = "Modern & minimalistic load balancer for the Сloud era";
+    description = "Modern & minimalistic load balancer for the Cloud era";
     homepage = "https://gobetween.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tomberek ];
diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
index b22d1cbc884e..c59623faf076 100644
--- a/pkgs/development/python-modules/dkimpy/default.nix
+++ b/pkgs/development/python-modules/dkimpy/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     description = "DKIM + ARC email signing/verification tools + Python module";
     longDescription = ''
       Python module that implements DKIM (DomainKeys Identified Mail) email
-      signing and verification. It also provides a number of convєnient tools
+      signing and verification. It also provides a number of convenient tools
       for command line signing and verification, as well as generating new DKIM
       records. This version also supports the experimental Authenticated
       Received Chain (ARC) protocol.
