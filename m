From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.kodi-platform: set license
Date: Mon, 04 May 2026 15:07:37 +0000
Message-ID: <516540.patch.abfd48c7e1de@nixpkgs.nixlore.dev>
In-Reply-To: <516540@nixpkgs.nixlore.dev>
References: <516540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516540/commits/abfd48c7e1de789e643f9e00b248c79ce126b821
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/xbmc/kodi-platform/blob/844cf3ef5ad0649b8d97894d422928ec8a7a7d71/src/util/XMLUtils.cpp#L2-L18
---
 .../applications/video/kodi/addons/kodi-platform/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/kodi/addons/kodi-platform/default.nix b/pkgs/applications/video/kodi/addons/kodi-platform/default.nix
index 0b4682ce94e3..7bf24912818a 100644
--- a/pkgs/applications/video/kodi/addons/kodi-platform/default.nix
+++ b/pkgs/applications/video/kodi/addons/kodi-platform/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -23,4 +24,8 @@ stdenv.mkDerivation rec {
     libcec_platform
     tinyxml
   ];
+
+  meta = {
+    license = lib.licenses.gpl2Plus;
+  };
 }
