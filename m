From: =?utf-8?q?Adomas_Jatu=C5=BEis?= <adomixaszvers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keystore-explorer: use jdk17
Date: Wed, 11 Feb 2026 06:48:16 +0000
Message-ID: <489334.patch.845879107082@nixpkgs.nixlore.dev>
In-Reply-To: <489334@nixpkgs.nixlore.dev>
References: <489334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489334/commits/845879107082d3d9c705f8faa63b65ddb3d489e9
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Java 17 is the new minimal version as stated in release notes of 5.6.1
---
 pkgs/by-name/ke/keystore-explorer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keystore-explorer/package.nix b/pkgs/by-name/ke/keystore-explorer/package.nix
index 44f463c149ca..978ee1f17ce1 100644
--- a/pkgs/by-name/ke/keystore-explorer/package.nix
+++ b/pkgs/by-name/ke/keystore-explorer/package.nix
@@ -2,13 +2,13 @@
   fetchzip,
   lib,
   stdenv,
-  jdk11,
+  jdk17,
   runtimeShell,
   glib,
   wrapGAppsHook3,
 }:
 let
-  jdk = jdk11;
+  jdk = jdk17;
 in
 stdenv.mkDerivation (finalAttrs: {
   version = "5.6.1";
