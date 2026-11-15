From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/35] lxqt.lxqt-openssh-askpass: 2.4.0 -> 2.5.0
Date: Sun, 15 Nov 2026 19:55:57 +0000
Message-ID: <588718.patch.1bef94235823@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/1bef9423582355ba284ac9f9af2e57ed9fc50bfa
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lxqt-openssh-askpass/compare/2.4.0...2.5.0
---
 pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
index cec884533e6c..f9673b212fab 100644
--- a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxqt-openssh-askpass";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-openssh-askpass";
     rev = version;
-    hash = "sha256-87soVKVcC3B6Wm7iRy15k/rjLb9OX/2se0btIOyKA6Q=";
+    hash = "sha256-Mynslfv3rxStTRxWhcfjMF2X0/b85B18QEzTgMPAM8M=";
   };
 
   nativeBuildInputs = [
