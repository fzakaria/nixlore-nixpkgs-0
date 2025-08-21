From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/41] Delete pkgs/by-name/go/gobj11 directory
Date: Thu, 21 Aug 2025 11:31:41 +0000
Message-ID: <435551.patch.c464b87ea5a5@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/c464b87ea5a5d0ebffcfce94c25a523a47bada55
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobj11/package.nix | 11 -----------
 1 file changed, 11 deletions(-)
 delete mode 100644 pkgs/by-name/go/gobj11/package.nix

diff --git a/pkgs/by-name/go/gobj11/package.nix b/pkgs/by-name/go/gobj11/package.nix
deleted file mode 100644
index 3f9c151a70c2..000000000000
--- a/pkgs/by-name/go/gobj11/package.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ wrapCC, gcc10 }:
-# Use the same GCC version as the one from stdenv by default
-wrapCC (
-  gcc10.cc.override {
-    name = "gobjc";
-    langCC = true;
-    langC = true;
-    langObjCpp = true;
-    langObjC = true;
-  }
-)
\ No newline at end of file
