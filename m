From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bartender: 6.5.2 -> 6.6.2
Date: Tue, 06 Oct 2026 04:57:30 +0000
Message-ID: <570750.patch.b9f9b760d8fa@nixpkgs.nixlore.dev>
In-Reply-To: <570750@nixpkgs.nixlore.dev>
References: <570750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570750/commits/b9f9b760d8fa378fe07ff35a50662146f5de4b11
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://downloads.macbartender.com/B2/updates/6-6-2/rnotes.html
---
 pkgs/by-name/ba/bartender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bartender/package.nix b/pkgs/by-name/ba/bartender/package.nix
index 3b62a9c9020e..d322ffa692bd 100644
--- a/pkgs/by-name/ba/bartender/package.nix
+++ b/pkgs/by-name/ba/bartender/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bartender";
-  version = "6.5.2";
+  version = "6.6.2";
 
   src = fetchzip {
     url = "https://downloads.macbartender.com/B2/updates/${
       builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     }/Bartender%20${lib.versions.major finalAttrs.version}.zip";
-    hash = "sha256-b2FOhbsVCk8Ae5g/Si9RJLmgN+v5ETnxaRas3GOTb08=";
+    hash = "sha256-anIvq/M0/LcnRfVcOq0F7LWx5NSNVyqjfpWfmC/XmkY=";
   };
 
   dontPatch = true;
