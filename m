From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-librespot: 0.10.6 -> 0.10.7
Date: Fri, 27 Nov 2026 19:42:27 +0000
Message-ID: <594322.patch.4fb65035616f@nixpkgs.nixlore.dev>
In-Reply-To: <594322@nixpkgs.nixlore.dev>
References: <594322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594322/commits/4fb65035616f4a92c37ce9f15448df91b1c0b42f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-librespot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-librespot/package.nix b/pkgs/by-name/go/go-librespot/package.nix
index de119b83b95f..aac0c48b8a51 100644
--- a/pkgs/by-name/go/go-librespot/package.nix
+++ b/pkgs/by-name/go/go-librespot/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-librespot";
-  version = "0.10.6";
+  version = "0.10.7";
 
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     owner = "devgianlu";
     repo = "go-librespot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P9XWG+tmeQH5VfQzoZH72fWtBgm/23ZPlQbUUcpnH4I=";
+    hash = "sha256-B2nxHf9QCfPhK7KMiEG5aPbXlXndhfOnaqgZTvs+08Q=";
   };
 
   vendorHash = "sha256-CZI3Xv1N5dZ0YV9le7mw3+awgRC2SPLxwCbS/0464+E=";
