From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cisco-packet-tracer_9: 9.0.0 -> 9.0.1
Date: Thu, 10 Sep 2026 10:43:32 +0000
Message-ID: <561878.patch.5e3b7941cd8f@nixpkgs.nixlore.dev>
In-Reply-To: <561878@nixpkgs.nixlore.dev>
References: <561878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561878/commits/5e3b7941cd8fb40772846959587ecc738c12f2c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 546627746379662b62a287d515ecd97a4172db00)
---
 pkgs/by-name/ci/cisco-packet-tracer_9/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
index 4dba6142cfc4..48d19debca0c 100644
--- a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
+++ b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
@@ -6,7 +6,7 @@
   libxkbfile,
   requireFile,
   stdenvNoCC,
-  version ? "9.0.0",
+  version ? "9.0.1",
 }:
 
 let
@@ -17,9 +17,9 @@ let
     src =
       let
         sources = {
-          "9.0.0" = {
-            name = "CiscoPacketTracer_900_Ubuntu_64bit.deb";
-            hash = "sha256-3ZrA1Mf8N9y2j2J/18fm+m1CAMFEklJuVhi5vRcu2SA=";
+          "9.0.1" = {
+            name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
+            hash = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
           };
         };
       in
@@ -66,8 +66,8 @@ appimageTools.wrapType2 rec {
     ''
       mv $out/bin/${pname} $out/bin/packettracer9
 
-      install -Dm444 ${contents}/CiscoPacketTracer-9.0.0.desktop $out/share/applications/cisco-packet-tracer-9.desktop
-      install -Dm444 ${contents}/CiscoPacketTracerPtsa-9.0.0.desktop $out/share/applications/cisco-packet-tracer-ptsa-9.desktop
+      install -Dm444 ${contents}/CiscoPacketTracer-9.0.1.desktop $out/share/applications/cisco-packet-tracer-9.desktop
+      install -Dm444 ${contents}/CiscoPacketTracerPtsa-9.0.1.desktop $out/share/applications/cisco-packet-tracer-ptsa-9.desktop
       substituteInPlace $out/share/applications/* \
         --replace-fail "Exec=@EXEC_PATH@" "Exec=packettracer9" \
         --replace-fail "Icon=app" "Icon=cisco-packet-tracer-9"
