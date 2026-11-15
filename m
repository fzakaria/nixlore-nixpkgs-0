From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] lxqt.lxqt-wayland-session: 0.4.1 -> 0.5.0
Date: Sun, 15 Nov 2026 19:56:06 +0000
Message-ID: <588718.patch.29fa8223d7e8@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/29fa8223d7e8dd5ab9782b32a6ccdcc8a77348e9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lxqt-wayland-session/compare/0.4.1...0.5.0
---
 pkgs/desktops/lxqt/lxqt-wayland-session/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
index 881e7bc67a4d..9fabae37621a 100644
--- a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxqt-wayland-session";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-wayland-session";
     rev = version;
-    hash = "sha256-7wNp1a+JCnFu2h391KUeNRlZqybA5gY3ZCciYbIx5Rs=";
+    hash = "sha256-Gkrw6OuSJbI6wrZSHbPiRoYIsl+ndUdBvrfSR2xny+k=";
   };
 
   nativeBuildInputs = [
