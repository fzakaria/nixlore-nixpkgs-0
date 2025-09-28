From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smtp4dev: 3.10.1 -> 3.10.2
Date: Sun, 28 Sep 2025 10:57:26 +0000
Message-ID: <446884.patch.8a3fea6e876f@nixpkgs.nixlore.dev>
In-Reply-To: <446884@nixpkgs.nixlore.dev>
References: <446884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446884/commits/8a3fea6e876f9f336e086f158926650cf3fd7666
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rnwood/smtp4dev/compare/3.10.1...3.10.2

(cherry picked from commit 87f49aed8075e600a7e2b0cdbdd10b52d4608907)
---
 pkgs/by-name/sm/smtp4dev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index b36cf4518a5b..d2e6ebe89ba0 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "smtp4dev";
-  version = "3.10.1";
+  version = "3.10.2";
 
   src = fetchFromGitHub {
     owner = "rnwood";
     repo = "smtp4dev";
     tag = finalAttrs.version;
-    hash = "sha256-bhS2/YO7jejw6+qx6EdLH98SnxeqMWajSz8i7ocNVX8=";
+    hash = "sha256-0j5r5YO1wHg3N/OX81UE2YCqhqIaQuSGZa2uh2y+zqs=";
   };
 
   patches = [ ./smtp4dev-npm-packages.patch ];
