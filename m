From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partclone: 0.3.54 -> 0.3.55
Date: Fri, 27 Nov 2026 15:43:24 +0000
Message-ID: <594233.patch.797c2caf0c80@nixpkgs.nixlore.dev>
In-Reply-To: <594233@nixpkgs.nixlore.dev>
References: <594233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594233/commits/797c2caf0c8073644a62c6cb78aab75ac03eca22
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/partclone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index 5c9128df5c76..31a326e7da2d 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "partclone";
-  version = "0.3.54";
+  version = "0.3.55";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Thomas-Tsai";
     repo = "partclone";
-    rev = finalAttrs.version;
-    hash = "sha256-6ahyj5kGDsnBNDIhCmW0uwySeyh+uvtbf2nljtZ9Dqg=";
+    tag = finalAttrs.version;
+    hash = "sha256-5NGYE2V9+IOlz5+pIicGzBSL3mDcigYJTZCKLYb1VgY=";
   };
 
   nativeBuildInputs = [
