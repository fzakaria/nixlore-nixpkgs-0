From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/41] Delete pkgs/by-name/go/gobj12 directory
Date: Thu, 21 Aug 2025 11:31:42 +0000
Message-ID: <435551.patch.dd1ea5fe31c4@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/dd1ea5fe31c495849ccbc7d58f49744f73749ac5
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobj12/package.nix | 11 -----------
 1 file changed, 11 deletions(-)
 delete mode 100644 pkgs/by-name/go/gobj12/package.nix

diff --git a/pkgs/by-name/go/gobj12/package.nix b/pkgs/by-name/go/gobj12/package.nix
deleted file mode 100644
index f93d3f2d78b0..000000000000
--- a/pkgs/by-name/go/gobj12/package.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ wrapCC, gcc12 }:
-# Use the same GCC version as the one from stdenv by default
-wrapCC (
-  gcc12.cc.override {
-    name = "gobjc";
-    langCC = true;
-    langC = true;
-    langObjCpp = true;
-    langObjC = true;
-  }
-)
\ No newline at end of file
