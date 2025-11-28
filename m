From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readeck: 0.21.2 -> 0.21.3
Date: Fri, 28 Nov 2025 13:26:21 +0000
Message-ID: <465942.patch.ae2f1a2bfd75@nixpkgs.nixlore.dev>
In-Reply-To: <465942@nixpkgs.nixlore.dev>
References: <465942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465942/commits/ae2f1a2bfd7588ef415fbf4ff5cf80e1a4ea1291
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86b331863f7bf834091e5c4c3bccf8345991b32d)
---
 pkgs/by-name/re/readeck/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
index b5f32fa78182..763363ea4696 100644
--- a/pkgs/by-name/re/readeck/package.nix
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -10,21 +10,16 @@
 
 buildGoModule rec {
   pname = "readeck";
-  version = "0.21.2";
+  version = "0.21.3";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "readeck";
     repo = "readeck";
     tag = version;
-    hash = "sha256-qbH95jsOrB/AEw4uy0DXfRCqLL+VSj9322PeP5mUgdk=";
+    hash = "sha256-d4FLyD2uOngUANc7fai8j0wZSY1ISS18JEBDxCqXdQw=";
   };
 
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail 'go 1.25.4' 'go 1.25.3'
-  '';
-
   nativeBuildInputs = [
     nodejs
     npmHooks.npmConfigHook
@@ -67,10 +62,10 @@ buildGoModule rec {
 
   npmDeps = fetchNpmDeps {
     src = "${src}/web";
-    hash = "sha256-yhheyR9drXFgIdUIjfNe1rZWlNR1ShZooIZ12eIwlHM=";
+    hash = "sha256-XT+4IR1xVXiDY4wx2smt0pcNUx6UFoXYq+zxvbGsQ8A=";
   };
 
-  vendorHash = "sha256-Lf4chATpS+vwuWsrO3weVS/GvwWTvnT2FRu04wZLHZ8=";
+  vendorHash = "sha256-IWRlruj+zYixCRgbaf7QYBeCGwzf0qRY8OFa4s/PzME=";
 
   meta = {
     description = "Web application that lets you save the readable content of web pages you want to keep forever";
