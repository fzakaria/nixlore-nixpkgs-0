From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebuff: 1.0.615 -> 1.0.620
Date: Tue, 17 Feb 2026 08:46:48 +0000
Message-ID: <491329.patch.d5d28e152ac4@nixpkgs.nixlore.dev>
In-Reply-To: <491329@nixpkgs.nixlore.dev>
References: <491329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491329/commits/d5d28e152ac4760b61e3e9ca93294017ba9aa23c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebuff/package-lock.json | 8 ++++----
 pkgs/by-name/co/codebuff/package.nix       | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/codebuff/package-lock.json b/pkgs/by-name/co/codebuff/package-lock.json
index b73f0ec07579..e5a5b5be5324 100644
--- a/pkgs/by-name/co/codebuff/package-lock.json
+++ b/pkgs/by-name/co/codebuff/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "codebuff": "^1.0.615"
+        "codebuff": "^1.0.620"
       }
     },
     "node_modules/@isaacs/fs-minipass": {
@@ -30,9 +30,9 @@
       }
     },
     "node_modules/codebuff": {
-      "version": "1.0.615",
-      "resolved": "https://registry.npmjs.org/codebuff/-/codebuff-1.0.615.tgz",
-      "integrity": "sha512-AT/26v1mINZyCJurlvTqQo7ga7EGH9UtC+IHppVAnwDZ9XNzZim5/y4EfDUHUnJM5tH1mCnWwsYQVk4X0BeNkw==",
+      "version": "1.0.620",
+      "resolved": "https://registry.npmjs.org/codebuff/-/codebuff-1.0.620.tgz",
+      "integrity": "sha512-xgWDcZsljfaeefGi+WBrj3Z4l3WR46+7WDyB3kJIZnCIUfoG0qOzppxPoJFtabBtFpC2MYhdvAfXETB0ELzzTQ==",
       "cpu": [
         "x64",
         "arm64"
diff --git a/pkgs/by-name/co/codebuff/package.nix b/pkgs/by-name/co/codebuff/package.nix
index 84f82de76679..070c0520c8c3 100644
--- a/pkgs/by-name/co/codebuff/package.nix
+++ b/pkgs/by-name/co/codebuff/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "codebuff";
-  version = "1.0.615";
+  version = "1.0.620";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/codebuff/-/codebuff-${version}.tgz";
-    hash = "sha256-4nO7OFr4NDwUo70wHKRJGiGRvKaqOXog0evn5kotxY8=";
+    hash = "sha256-qMRv2vQeg61SXzs4NteLDwKFkJUHviMP2wSV/oBmklM=";
   };
 
-  npmDepsHash = "sha256-VoxULd9oOMvR8LLl6F6XuSM6nkqe+7mXgVFjWjeqdNE=";
+  npmDepsHash = "sha256-LgMLmtlZIQ++X5I0HDvIo4ithmyvFM9CFmVIZFD569g=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
