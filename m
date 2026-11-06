From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bentopdf: 2.8.10 -> 2.8.11
Date: Fri, 06 Nov 2026 05:38:17 +0000
Message-ID: <583874.patch.81aff5d83669@nixpkgs.nixlore.dev>
In-Reply-To: <583874@nixpkgs.nixlore.dev>
References: <583874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583874/commits/81aff5d8366924639ac6808a6853874603e0087b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
index 5888e7aeeaec..1eef3dba3acf 100644
--- a/pkgs/by-name/be/bentopdf/package.nix
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -8,15 +8,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bentopdf";
-  version = "2.8.10";
+  version = "2.8.11";
 
   src = fetchFromGitHub {
     owner = "alam00000";
     repo = "bentopdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BKwus1YcbaMvEfmeW296laf2s5Pbk9ZptYHes9cF754=";
+    hash = "sha256-ZhG2nkRJt5qMEHhYRyh5wmqS5oKn4f1HX/3Bt6xyJy8=";
   };
-  npmDepsHash = "sha256-OvbcC1Hu9T5vkRecuKl6/pdxMv+lurDDJvBwo5iMFLI=";
+  npmDepsHash = "sha256-tN6ky6c1WXKXEgb9Gx1mB+9UpjEPlBXcvqXdDgXOkG4=";
   npmDepsFetcherVersion = 2;
 
   npmBuildFlags = [
