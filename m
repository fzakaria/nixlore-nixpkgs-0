From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubridge: 1.3.2 -> 1.3.3
Date: Tue, 08 Dec 2026 13:24:06 +0000
Message-ID: <599244.patch.ae041a584b77@nixpkgs.nixlore.dev>
In-Reply-To: <599244@nixpkgs.nixlore.dev>
References: <599244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599244/commits/ae041a584b776e0b63fba2c5223e66dc39b4b20e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
index a1670a5c74ac..9d2325922ad4 100644
--- a/pkgs/by-name/ub/ubridge/package.nix
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ubridge";
-  version = "1.3.2";
+  version = "1.3.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNS3";
     repo = "ubridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KNhzRJB141KcTCa22BtIn7IzdY+/z8V8jysvfh56cws=";
+    hash = "sha256-KugXyzKnSmkqkfUqYZkHgjCC1XZcLtqV0blkUN+LI8U=";
   };
 
   postPatch = ''
