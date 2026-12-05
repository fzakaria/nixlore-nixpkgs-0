From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buf: 1.75.0 -> 1.76.0
Date: Sat, 05 Dec 2026 15:40:32 +0000
Message-ID: <597978.patch.d4c3b6d84ff9@nixpkgs.nixlore.dev>
In-Reply-To: <597978@nixpkgs.nixlore.dev>
References: <597978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597978/commits/d4c3b6d84ff96494fe89babd2d93cac9690c279d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8eac1d03429ae6e8fc16fe265a0497723a1f21a4)
---
 pkgs/by-name/bu/buf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buf/package.nix b/pkgs/by-name/bu/buf/package.nix
index c3fa9a504da5..7d8e52c59877 100644
--- a/pkgs/by-name/bu/buf/package.nix
+++ b/pkgs/by-name/bu/buf/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "buf";
-  version = "1.75.0";
+  version = "1.76.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "bufbuild";
     repo = "buf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G7la7dj1xrzVUZJUmnVtYacP3K1jCCVnUxBN+yadMoo=";
+    hash = "sha256-+Sg5Ae8jYKwP+h5vW39zlj5cNzjpjkIYamrMdwjhPao=";
   };
 
-  vendorHash = "sha256-kXtxVyyNt+uNS4hZHWYRrHalK2gAp3N67YRrL9Er+tE=";
+  vendorHash = "sha256-G9A+D7kCMGjxCRyN7gzYEGIcAehItq+57gd3nBLDSw0=";
 
   patches = [
     # Skip a test that requires networking to be available to work.
