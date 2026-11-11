From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins.vgmstream: 2026-06-22 -> 2026-11-08
Date: Wed, 11 Nov 2026 00:41:14 +0000
Message-ID: <586502.patch.b53bd59122fd@nixpkgs.nixlore.dev>
In-Reply-To: <586502@nixpkgs.nixlore.dev>
References: <586502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586502/commits/b53bd59122fd4d38f3fd4ed71b591b25905f9aca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/plugins/vgmstream.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix b/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
index 98669ee1c13d..561b91182d6a 100644
--- a/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deadbeef-vgmstream-plugin";
-  version = "2026-06-22";
+  version = "2026-11-08";
 
   src = fetchFromGitHub {
     owner = "jchv";
     repo = "deadbeef-vgmstream";
     rev = finalAttrs.version;
-    hash = "sha256-pX6uhrLgJ2sWwm2tR45YuYbICrP8fKgOD/TXV79bHn4=";
+    hash = "sha256-2Lq72+zRcT8IHfd2e6F8zV/eJbHMot05cKaeblAD4bE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
