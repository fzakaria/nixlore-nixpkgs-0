From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/42] anydesk: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:22 +0000
Message-ID: <597089.patch.5fa4c8d44b33@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/5fa4c8d44b3377f97f531517731c7a9011c26a89
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index c495bcec2692..e64a822c9fc3 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   dbus,
   harfbuzz,
-  libz,
+  zlib,
   libGLU,
   libGL,
   pango,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     dbus
     harfbuzz
-    libz
+    zlib
     stdenv.cc.cc
     pango
     libGLU
