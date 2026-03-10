From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] obs-studio: rename
Date: Tue, 10 Mar 2026 23:13:58 +0000
Message-ID: <498663.patch.7cf97580eb43@nixpkgs.nixlore.dev>
In-Reply-To: <498663@nixpkgs.nixlore.dev>
References: <498663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498663/commits/7cf97580eb4308936d53bee661d2048d8caae5b4
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/linux.nix b/pkgs/applications/video/obs-studio/linux.nix
index df89bb329967..fba714bd451d 100644
--- a/pkgs/applications/video/obs-studio/linux.nix
+++ b/pkgs/applications/video/obs-studio/linux.nix
@@ -18,7 +18,7 @@
   libjack2,
   libxkbcommon,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   qtbase,
   qtsvg,
   speex,
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     libv4l
     libxkbcommon
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     qtbase
     qtsvg
     speex
