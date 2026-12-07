From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vlc: switch from taglib_1 to taglib
Date: Mon, 07 Dec 2026 00:50:39 +0000
Message-ID: <598529.patch.25b286e1f680@nixpkgs.nixlore.dev>
In-Reply-To: <598529@nixpkgs.nixlore.dev>
References: <598529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598529/commits/25b286e1f68048db338d29ef34430706dd0a6c0e
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index a474cb764d74..339b744b68c1 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -77,7 +77,7 @@
   srt,
   stdenv,
   systemdLibs,
-  taglib_1,
+  taglib,
   unzip,
   wayland,
   wayland-protocols,
@@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     speex
     srt
     systemdLibs
-    taglib_1
+    taglib
     libxcb-keysyms
     zlib
   ]
