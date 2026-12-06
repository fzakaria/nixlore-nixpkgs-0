From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] anydesk: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:23 +0000
Message-ID: <598159.patch.12974a2e172c@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/12974a2e172c91c80000956bff3764f8370854a6
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fa4c8d44b3377f97f531517731c7a9011c26a89)
---
 pkgs/by-name/an/anydesk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index c48197b88452..0764f55d7bb6 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -13,7 +13,7 @@
   gtk3,
   dbus,
   harfbuzz,
-  libz,
+  zlib,
   libGLU,
   libGL,
   pango,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     dbus
     harfbuzz
-    libz
+    zlib
     stdenv.cc.cc
     pango
     libGLU
