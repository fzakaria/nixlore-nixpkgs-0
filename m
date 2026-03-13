From: "MeckeDev" <crafted.mecke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cs2-chat-translator: init at 0.1.0
Date: Fri, 13 Mar 2026 20:17:39 +0000
Message-ID: <499663.patch.0fc16406e045@nixpkgs.nixlore.dev>
In-Reply-To: <499663@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663/commits/0fc16406e0459ac42c5bf117f7092085a380a03e
X-GitHub-Login: MeckeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cs/cs2-chat-translator/package.nix        | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cs/cs2-chat-translator/package.nix b/pkgs/by-name/cs/cs2-chat-translator/package.nix
index 02c82572cd69..95bdd6603a21 100644
--- a/pkgs/by-name/cs/cs2-chat-translator/package.nix
+++ b/pkgs/by-name/cs/cs2-chat-translator/package.nix
@@ -1,13 +1,19 @@
-{ lib, buildNpmPackage, fetchFromGitHub, nodejs_20, xdotool }:
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_20,
+  xdotool,
+}:
 
 buildNpmPackage {
   pname = "cs2-chat-translator";
   version = "0.1.0";
 
   src = fetchFromGitHub {
-    owner  = "MeckeDev";
-    repo   = "cs2-chat-translator";
-    rev    = "main";  # besser: Tag wie v0.1.0, wenn du einen setzt
+    owner = "MeckeDev";
+    repo = "cs2-chat-translator";
+    rev = "main"; # besser: Tag wie v0.1.0, wenn du einen setzt
     sha256 = "sha256-KgWLpuUe4vyTNS89NnN2GtQsyGraCMuKgv91zNPdVoQ=";
   };
 
@@ -34,9 +40,9 @@ buildNpmPackage {
 
   meta = with lib; {
     description = "CS2 chat translator (Node.js + xdotool + google-translate-api-x).";
-    homepage    = "https://github.com/MeckeDev/cs2-chat-translator";
-    license     = licenses.mit;
-    platforms   = platforms.linux;
+    homepage = "https://github.com/MeckeDev/cs2-chat-translator";
+    license = licenses.mit;
+    platforms = platforms.linux;
     # optional, wenn du dich als Maintainer in nixpkgs einträgst:
     # maintainers = with maintainers; [ meckeDev ];
   };
