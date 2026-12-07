From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixman: test against wlroots_0_20
Date: Mon, 07 Dec 2026 22:00:59 +0000
Message-ID: <598971.patch.eba3899f266a@nixpkgs.nixlore.dev>
In-Reply-To: <598971@nixpkgs.nixlore.dev>
References: <598971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598971/commits/eba3899f266a185b3ca77676ab76e4ff7f3816a3
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/pi/pixman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index 93ebc40fffad..7c288f7d319f 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -14,7 +14,7 @@
   qemu,
   scribus,
   tigervnc,
-  wlroots_0_19,
+  wlroots_0_20,
   xwayland,
 
   gitUpdater,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
         qemu
         scribus
         tigervnc
-        wlroots_0_19
+        wlroots_0_20
         xwayland
         ;
       pkg-config = testers.hasPkgConfigModules {
