From: =?utf-8?q?Adomas_Jatu=C5=BEis?= <adomixaszvers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keystore-explorer: use jdk17
Date: Thu, 26 Mar 2026 13:46:08 +0000
Message-ID: <503750.patch.4bbc3f36c3b7@nixpkgs.nixlore.dev>
In-Reply-To: <503750@nixpkgs.nixlore.dev>
References: <503750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503750/commits/4bbc3f36c3b764c87b51ad1f90e1a336099c128a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Java 17 is the new minimal version as stated in release notes of 5.6.1

(cherry picked from commit 845879107082d3d9c705f8faa63b65ddb3d489e9)
---
 pkgs/by-name/ke/keystore-explorer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keystore-explorer/package.nix b/pkgs/by-name/ke/keystore-explorer/package.nix
index 646028c204ac..91f9edfcae41 100644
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
 stdenv.mkDerivation rec {
   version = "5.6.1";
