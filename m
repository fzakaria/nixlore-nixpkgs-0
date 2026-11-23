From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mochi: 26.10.1 -> 26.11.2
Date: Mon, 23 Nov 2026 07:06:52 +0000
Message-ID: <591991.patch.14990ab4efc6@nixpkgs.nixlore.dev>
In-Reply-To: <591991@nixpkgs.nixlore.dev>
References: <591991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591991/commits/14990ab4efc60c65688c3b3b7d40db0fed3d3818
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index edcb79958e7c..f2fd7aeffc5f 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -12,14 +12,14 @@
 
 let
   pname = "mochi";
-  version = "26.10.1";
+  version = "26.11.2";
 
   linux = appimageTools.wrapType2 (finalAttrs: {
     inherit pname version meta;
 
     src = fetchurl {
       url = "https://download.mochi.cards/releases/Mochi-${version}.AppImage";
-      hash = "sha256-dDF3R6KUoKWskMbFgRlQe6urgxJuv9PER/8hdc4Fkbg=";
+      hash = "sha256-LVDb5sjTzr/smvLpzvyJ4C16FEEIFDbOLMmp5V4K+vE=";
     };
 
     extraPkgs = pkgs: [ libxshmfence ];
@@ -40,7 +40,7 @@ let
 
     src = fetchurl {
       url = "https://download.mochi.cards/releases/Mochi-${version}-arm64.dmg";
-      hash = "sha256-lISGBc1/xU3NbPfEX3mO1zLfLTThT7ozdse61gbqKG0=";
+      hash = "sha256-+vNlaTwWw3qIoXM2IV9H8xKtUh46XAVLsDeK24HTDKA=";
     };
 
     sourceRoot = ".";
