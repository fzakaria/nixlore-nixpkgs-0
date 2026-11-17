From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novalist: 3.7.0 -> 3.7.2
Date: Tue, 17 Nov 2026 01:02:21 +0000
Message-ID: <589271.patch.1f87712bff26@nixpkgs.nixlore.dev>
In-Reply-To: <589271@nixpkgs.nixlore.dev>
References: <589271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589271/commits/1f87712bff26df7e847498fc0a50a51392c163b4
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Quirin Brändli <qbraendli@pm.me>
---
 pkgs/by-name/no/novalist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/novalist/package.nix b/pkgs/by-name/no/novalist/package.nix
index b4760693b787..a7befa7e11a1 100644
--- a/pkgs/by-name/no/novalist/package.nix
+++ b/pkgs/by-name/no/novalist/package.nix
@@ -17,7 +17,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "novalist";
-  version = "3.7.0";
+  version = "3.7.2";
 
   __structuredAttrs = true;
 
@@ -25,13 +25,13 @@ buildNpmPackage (finalAttrs: {
     owner = "Drommedhar";
     repo = "novalist-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kJgV+/LZYzsdV0KuZXnNUYIw/kVho2opASTZrnNDja8=";
+    hash = "sha256-eqz+I1Z1qFvzQspeTaoZ/si+mzcT1UaJZPH0aPapuGk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
 
   nodejs = nodejs_24;
-  npmDepsHash = "sha256-Pl1RI3sKWnx4vsu/93Rhf+SP/D/oZNfYxAjWrHBJ5OU=";
+  npmDepsHash = "sha256-MOBqi/lJ4ysb3/A9pYVlZ6nrLEe9+8XmWqKesSrdq+8=";
   npmFlags = [ "--ignore-scripts" ];
   makeCacheWritable = true;
 
