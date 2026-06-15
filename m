From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins.vgmstream: 2026-05-24 -> 2026-06-22
Date: Mon, 15 Jun 2026 11:59:42 +0000
Message-ID: <531951.patch.70013b667314@nixpkgs.nixlore.dev>
In-Reply-To: <531951@nixpkgs.nixlore.dev>
References: <531951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531951/commits/70013b667314c8722504abcef9930fe76b665c52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/plugins/vgmstream.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix b/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
index 665b685932f9..98669ee1c13d 100644
--- a/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deadbeef-vgmstream-plugin";
-  version = "2026-05-24";
+  version = "2026-06-22";
 
   src = fetchFromGitHub {
     owner = "jchv";
     repo = "deadbeef-vgmstream";
     rev = finalAttrs.version;
-    hash = "sha256-wuyqAAcNQZH7HeDve4ZXXK5q28lFfSYracCVuGjxfbw=";
+    hash = "sha256-pX6uhrLgJ2sWwm2tR45YuYbICrP8fKgOD/TXV79bHn4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
