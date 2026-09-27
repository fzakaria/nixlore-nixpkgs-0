From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archon-lite: 9.5.0 -> 9.6.80
Date: Sun, 27 Sep 2026 19:18:34 +0000
Message-ID: <567604.patch.0d9bd0c6ff7e@nixpkgs.nixlore.dev>
In-Reply-To: <567604@nixpkgs.nixlore.dev>
References: <567604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567604/commits/0d9bd0c6ff7e562b96aefa3bd226a5d26eefd546
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d08a069e9836bea10545fb7078d413a562cb858a)

Reason: stable branch does not support the finalAttrs format for
AppImages
---
 pkgs/by-name/ar/archon-lite/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
index 44f1c24e4546..aa2cbc5f11c9 100644
--- a/pkgs/by-name/ar/archon-lite/package.nix
+++ b/pkgs/by-name/ar/archon-lite/package.nix
@@ -6,10 +6,11 @@
 }:
 let
   pname = "archon-lite";
-  version = "9.5.0";
+  version = "9.6.80";
+
   src = fetchurl {
     url = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/download/v${version}/archon-lite-v${version}.AppImage";
-    hash = "sha256-ZuALgVtqsYtvnSq8hkJL4A+i4UaEpk+2L3bpSEXrhRM=";
+    hash = "sha256-LiP0PAEShUWHokMJ0AjRniYZjpnEhl7SUz2tkJKnd80=";
   };
 
   extracted = appimageTools.extractType2 { inherit pname version src; };
