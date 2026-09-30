From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkle: 1.26.8 -> 1.26.9
Date: Wed, 30 Sep 2026 20:43:13 +0000
Message-ID: <568776.patch.6d1acb3b3a0a@nixpkgs.nixlore.dev>
In-Reply-To: <568776@nixpkgs.nixlore.dev>
References: <568776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568776/commits/6d1acb3b3a0af7328270d56630d7a569bac54dfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index 3f3ac2be4e4c..339b7a4a667a 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -49,7 +49,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "sparkle";
-  version = "1.26.8";
+  version = "1.26.9";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ buildNpmPackage (finalAttrs: {
     owner = "xishang0128";
     repo = "sparkle";
     tag = finalAttrs.version;
-    hash = "sha256-hAUc8T+xHRDwP0mj8wyd0+pNR5B5QEj4PXZVookxJeE=";
+    hash = "sha256-NhRe7PHdOiw4W5JH+T2dJiACQXknwGUv00Wq7zBERlU=";
   };
 
   npmDeps = null;
@@ -66,7 +66,7 @@ buildNpmPackage (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-VTeLrZz6nVfVmVJHMwkGTfVYl7Qs2ph3uHtOE8qoq/Q=";
+    hash = "sha256-MrVdpeNhx9NzyTK4srREy8miku/0OHJjr3jeACuXLE0=";
   };
 
   nativeBuildInputs = [
