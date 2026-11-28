From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcb-imdkit: 1.0.9 -> 1.0.11
Date: Sat, 28 Nov 2026 13:16:07 +0000
Message-ID: <594567.patch.55c7cd27b265@nixpkgs.nixlore.dev>
In-Reply-To: <594567@nixpkgs.nixlore.dev>
References: <594567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594567/commits/55c7cd27b26542413e100e30550e78b25fc5d207
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcb-imdkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcb-imdkit/package.nix b/pkgs/by-name/xc/xcb-imdkit/package.nix
index 2f29a4ebe58f..86994b24380c 100644
--- a/pkgs/by-name/xc/xcb-imdkit/package.nix
+++ b/pkgs/by-name/xc/xcb-imdkit/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcb-imdkit";
-  version = "1.0.9";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "xcb-imdkit";
     rev = finalAttrs.version;
-    hash = "sha256-QfuetGPY6u4OhFiE5/CoVEpdODWnd1PHWBtM3ymsZ98=";
+    hash = "sha256-yREbXFt+O1v4y3iYjhmecQWDWA/2UufjjwwaQoEUqZA=";
   };
 
   strictDeps = true;
