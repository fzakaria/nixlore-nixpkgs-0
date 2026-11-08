From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dux-calendar: 2.1.1 -> 2.1.2
Date: Sun, 08 Nov 2026 18:45:17 +0000
Message-ID: <585044.patch.0074e49c06f8@nixpkgs.nixlore.dev>
In-Reply-To: <585044@nixpkgs.nixlore.dev>
References: <585044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585044/commits/0074e49c06f85330775db9c6fa350cac8361aa8c
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-calendar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index 6ad7f2aba1bf..489025e89426 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  buildGoLatestModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   stdenv,
 }:
 
-buildGoLatestModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.1.1";
+  version = "2.1.2";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoLatestModule (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-tRNu6U4Qlmm/sw0dvERTlGo634ALP2hbVww+Aiv9bl0=";
+    hash = "sha256-8S/mHD5H7n/8ByHEjnOkMXIGoV77QdKM2TuLQZK5lIs=";
   };
 
   modRoot = "core";
