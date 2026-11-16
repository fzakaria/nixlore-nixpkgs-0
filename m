From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goctl: 1.10.2 -> 1.11.0
Date: Mon, 16 Nov 2026 02:04:49 +0000
Message-ID: <588850.patch.677aaf151474@nixpkgs.nixlore.dev>
In-Reply-To: <588850@nixpkgs.nixlore.dev>
References: <588850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588850/commits/677aaf151474b4fd45d47ab4c814f034820ecd36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goctl/package.nix b/pkgs/by-name/go/goctl/package.nix
index d08a5da4814c..0adde6fabe2b 100644
--- a/pkgs/by-name/go/goctl/package.nix
+++ b/pkgs/by-name/go/goctl/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goctl";
-  version = "1.10.2";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "zeromicro";
     repo = "go-zero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-he/c3l8+LptW09wMR6qvQ03686dguKB3n9o4ja85nK8=";
+    hash = "sha256-fzvYlFIfFymQihyyD9z+kbhX279m3ZRIusKM/9fjXQY=";
   };
 
-  vendorHash = "sha256-i2dOY/incZ4JdYui8PZvN8eWdNHbHi3a38Zkqy8+lRM=";
+  vendorHash = "sha256-dLKcsCcODtAjMGpaGyogHk8z5e0ppJ3PoRF4NDs+Ye4=";
 
   modRoot = "tools/goctl";
   subPackages = [ "." ];
