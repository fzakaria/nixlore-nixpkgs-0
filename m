From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-rgb: 1.1.0 -> 1.1.1
Date: Thu, 01 Jan 2026 00:36:05 +0000
Message-ID: <475748.patch.514d777912d6@nixpkgs.nixlore.dev>
In-Reply-To: <475748@nixpkgs.nixlore.dev>
References: <475748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475748/commits/514d777912d6ab6d8b7d852c5ba6ad29c46f9ac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-rgb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-rgb/package.nix b/pkgs/by-name/xo/xorg-rgb/package.nix
index 6257c405a42b..d6bf7f6242b9 100644
--- a/pkgs/by-name/xo/xorg-rgb/package.nix
+++ b/pkgs/by-name/xo/xorg-rgb/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rgb";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "https://xorg.freedesktop.org/archive/individual/app/rgb-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/APX9W5bKmF2aBZ/iSeUjM5U+TCX58zZ8FYHf0ee03s=";
+    hash = "sha256-yA/ygKAvVsMPrcLfohD8aXnEq5aK+jFSeMuXdotk7Ks=";
   };
 
   nativeBuildInputs = [ pkg-config ];
