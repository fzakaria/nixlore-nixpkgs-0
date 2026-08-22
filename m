From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newelle: 1.4.5 -> 1.5.0
Date: Sat, 22 Aug 2026 10:30:28 +0000
Message-ID: <555355.patch.bf2b94e8a23f@nixpkgs.nixlore.dev>
In-Reply-To: <555355@nixpkgs.nixlore.dev>
References: <555355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555355/commits/bf2b94e8a23f7e5e3f39d98af5e548262d89b890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newelle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index 293b66227eec..7fb20681f6eb 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -21,7 +21,7 @@
 }:
 
 let
-  version = "1.4.5";
+  version = "1.5.0";
 in
 python3Packages.buildPythonApplication {
   pname = "newelle";
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication {
     owner = "qwersyk";
     repo = "Newelle";
     tag = version;
-    hash = "sha256-GcNAwrk5y6F0BgRy69nRePkX4WoYviWsB+8X/+N5QwE=";
+    hash = "sha256-P+bwcqrF9BTKFb47vVBO1GzFaqb6zMpaeYlI2g9rhX4=";
   };
 
   postPatch = ''
