From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novalist: 3.7.2 -> 3.8.2
Date: Fri, 04 Dec 2026 23:25:11 +0000
Message-ID: <597716.patch.def825f88c26@nixpkgs.nixlore.dev>
In-Reply-To: <597716@nixpkgs.nixlore.dev>
References: <597716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597716/commits/def825f88c26adb57f6264a026f277f384320383
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novalist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/novalist/package.nix b/pkgs/by-name/no/novalist/package.nix
index a7befa7e11a1..fbdfcb89cb37 100644
--- a/pkgs/by-name/no/novalist/package.nix
+++ b/pkgs/by-name/no/novalist/package.nix
@@ -17,7 +17,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "novalist";
-  version = "3.7.2";
+  version = "3.8.2";
 
   __structuredAttrs = true;
 
@@ -25,13 +25,13 @@ buildNpmPackage (finalAttrs: {
     owner = "Drommedhar";
     repo = "novalist-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eqz+I1Z1qFvzQspeTaoZ/si+mzcT1UaJZPH0aPapuGk=";
+    hash = "sha256-U+nbu659JzOC/coBfGQ5o4sK18Ty+dR5OuYb3pr3FmA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
 
   nodejs = nodejs_24;
-  npmDepsHash = "sha256-MOBqi/lJ4ysb3/A9pYVlZ6nrLEe9+8XmWqKesSrdq+8=";
+  npmDepsHash = "sha256-PyoNs+Ql9pB1JBTF5URmJVX5LfP4kNg2jfCW6yBGvFQ=";
   npmFlags = [ "--ignore-scripts" ];
   makeCacheWritable = true;
 
