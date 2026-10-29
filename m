From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtwitch: switch upstream to codeberg
Date: Thu, 29 Oct 2026 03:19:22 +0000
Message-ID: <580363.patch.a2dd6610f8a0@nixpkgs.nixlore.dev>
In-Reply-To: <580363@nixpkgs.nixlore.dev>
References: <580363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580363/commits/a2dd6610f8a01e9e6881b39ed8c6af9725b9e086
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtwitch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
index 2de0d03a473f..5ed33e44d2b8 100644
--- a/pkgs/by-name/wt/wtwitch/package.nix
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -2,7 +2,7 @@
   bash,
   coreutils-prefixed,
   curl,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   gnused,
   gnugrep,
   installShellFiles,
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wtwitch";
   version = "2.6.3";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "krathalan";
     repo = "wtwitch";
     tag = finalAttrs.version;
@@ -86,7 +86,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Terminal user interface for Twitch";
-    homepage = "https://github.com/krathalan/wtwitch";
+    homepage = "https://codeberg.org/krathalan/wtwitch";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = lib.platforms.all;
