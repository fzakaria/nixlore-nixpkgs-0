From: "Raf Pauwels" <rs_net.git@pauwels-cordier.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperion-ng: add sqlite to runtime dependencies
Date: Sat, 03 Jan 2026 23:07:54 +0000
Message-ID: <476734.patch.a1d111f68c6c@nixpkgs.nixlore.dev>
In-Reply-To: <476734@nixpkgs.nixlore.dev>
References: <476734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476734/commits/a1d111f68c6cd073e4aaa2dff18d5b44d938db54
X-GitHub-Login: pezewever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/hyperion-ng/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/hyperion-ng/default.nix b/pkgs/applications/video/hyperion-ng/default.nix
index adb9eebc91ba..d9537c216b66 100644
--- a/pkgs/applications/video/hyperion-ng/default.nix
+++ b/pkgs/applications/video/hyperion-ng/default.nix
@@ -25,6 +25,7 @@
   qtwebsockets,
   withRPiDispmanx ? false,
   libraspberrypi,
+  sqlite,
 }:
 
 stdenv.mkDerivation rec {
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
     qtsvg
     qtwebsockets
     qtx11extras
+    sqlite
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libcec
   ++ lib.optional withRPiDispmanx libraspberrypi;
