From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/57] polonium: 1.1 -> 1.2.0
Date: Sun, 21 Jun 2026 21:12:17 +0000
Message-ID: <534037.patch.71850eefeb69@nixpkgs.nixlore.dev>
In-Reply-To: <534037@nixpkgs.nixlore.dev>
References: <534037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534037/commits/71850eefeb69ee0bcf5726069193ab746f7f0872
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polonium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
index 339ac13fbc08..831659f414ab 100644
--- a/pkgs/by-name/po/polonium/package.nix
+++ b/pkgs/by-name/po/polonium/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "polonium";
-  version = "1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "zeroxoneafour";
     repo = "polonium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rn6mfn1R7K36fcLfIlt89SSfDQ8r6Ck0lHcI0H/yGWI=";
+    hash = "sha256-R50Br8GGVVkA/AtXvYazgBWSEax0KEvWwyFQv3zqWqU=";
     fetchSubmodules = true;
   };
 
-  npmDepsHash = "sha256-9j5UxPRfFnaqDAW877TDNHH4rmN5QvzsUSeRVCjIz3g=";
+  npmDepsHash = "sha256-T8dW+ctRlN8fIJtPKy0niWcCuQTd3GV5MbmaZf8CqZk=";
 
   __structuredAttrs = true;
 
