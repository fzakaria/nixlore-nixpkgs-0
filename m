From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nucleus: 2 -> 3
Date: Sun, 24 May 2026 16:01:47 +0000
Message-ID: <523658.patch.028e067abdfc@nixpkgs.nixlore.dev>
In-Reply-To: <523658@nixpkgs.nixlore.dev>
References: <523658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523658/commits/028e067abdfc18c12bb21f86c3fc759ca3994377
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nucleus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
index 0f1987f1f10c..98b6038eeef7 100644
--- a/pkgs/by-name/nu/nucleus/package.nix
+++ b/pkgs/by-name/nu/nucleus/package.nix
@@ -14,7 +14,7 @@
   nix-update-script,
 }:
 let
-  version = "2";
+  version = "3";
 in
 python3Packages.buildPythonApplication {
   pname = "nucleus";
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication {
     owner = "lo-vely";
     repo = "nucleus";
     tag = "v${version}";
-    hash = "sha256-VBKeHKmNYB2P3x+C7HOzXHjkuUqR6GWoHihAXxhV0wY=";
+    hash = "sha256-0IuFKOadweGYvflCN2c1hvW+X4GzvqG8ZRhPzuVSBr8=";
   };
 
   nativeBuildInputs = [
