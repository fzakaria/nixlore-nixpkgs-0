From: "chumion" <chumion@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everdo: fix download URL
Date: Thu, 25 Dec 2025 09:51:42 +0000
Message-ID: <474046.patch.65cbc962a700@nixpkgs.nixlore.dev>
In-Reply-To: <474046@nixpkgs.nixlore.dev>
References: <474046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474046/commits/65cbc962a70077459951563a706020ff9d0814d7
X-GitHub-Login: chumion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendor changed AppImage download URL; version unchanged; hash updated.
---
 pkgs/by-name/ev/everdo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/everdo/package.nix b/pkgs/by-name/ev/everdo/package.nix
index 9c9170360bc2..3dc11174021b 100644
--- a/pkgs/by-name/ev/everdo/package.nix
+++ b/pkgs/by-name/ev/everdo/package.nix
@@ -8,8 +8,8 @@ let
   version = "1.9.0";
 
   src = fetchurl {
-    url = "https://release.everdo.net/${version}/Everdo-${version}.AppImage";
-    hash = "sha256-0yxAzM+qmgm4E726QDYS9QwMdp6dUcuvjZzWYEZx7kU=";
+    url = "https://downloads.everdo.net/electron/Everdo-${version}.AppImage";
+    hash = "sha256-mM2rCjK548kjNR60Mr/YxBiVk+jxuVU01B9GHfIp1Mk=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
