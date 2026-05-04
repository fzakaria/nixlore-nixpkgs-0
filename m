From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbitmaps: 1.1.3 -> 1.1.4
Date: Mon, 04 May 2026 03:22:21 +0000
Message-ID: <516319.patch.69ce490c1d40@nixpkgs.nixlore.dev>
In-Reply-To: <516319@nixpkgs.nixlore.dev>
References: <516319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516319/commits/69ce490c1d400a50c7a06e73321425f72f3da2db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbitmaps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbitmaps/package.nix b/pkgs/by-name/xb/xbitmaps/package.nix
index 5d60e45dfdd9..d9370fbe5f5b 100644
--- a/pkgs/by-name/xb/xbitmaps/package.nix
+++ b/pkgs/by-name/xb/xbitmaps/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xbitmaps";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchurl {
     url = "mirror://xorg/individual/data/xbitmaps-${finalAttrs.version}.tar.xz";
-    hash = "sha256-rWytVIh4MqF9hsLM/F5Sod+rCQ+DB7FSx4sOFSnND3o=";
+    hash = "sha256-iVci8TbiHnKMUvLZn9La6VAYud2tG6wfKdYbzWWTch0=";
   };
 
   strictDeps = true;
