From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpciaccess: 0.18.1 -> 0.19
Date: Sat, 21 Mar 2026 03:48:04 +0000
Message-ID: <501839.patch.6b80bdb738cf@nixpkgs.nixlore.dev>
In-Reply-To: <501839@nixpkgs.nixlore.dev>
References: <501839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501839/commits/6b80bdb738cfa872242feda9da3e142a1f8af36f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpciaccess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
index 2815baac2da5..a9b96e07c577 100644
--- a/pkgs/by-name/li/libpciaccess/package.nix
+++ b/pkgs/by-name/li/libpciaccess/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpciaccess";
-  version = "0.18.1";
+  version = "0.19";
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libpciaccess-${finalAttrs.version}.tar.xz";
-    hash = "sha256-SvQ0RLOK21VF0O0cLORtlgjMR7McI4f8UYFlZ2Wm+nY=";
+    hash = "sha256-PFWqhsguVKTjEJeG8EY1MNU7NrbRz9FGFkVPmF3SqkM=";
   };
 
   strictDeps = true;
