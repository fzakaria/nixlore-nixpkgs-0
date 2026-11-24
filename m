From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitty-bin: 0.49.2 -> 0.51.1
Date: Tue, 24 Nov 2026 07:43:17 +0000
Message-ID: <592460.patch.d8ce1ddffa01@nixpkgs.nixlore.dev>
In-Reply-To: <592460@nixpkgs.nixlore.dev>
References: <592460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592460/commits/d8ce1ddffa016111cb9a9ee37b9f083cd552fd96
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kovidgoyal/kitty/compare/v0.49.2...v0.51.1

Changelog: https://github.com/kovidgoyal/kitty/blob/v0.51.1/docs/changelog.rst
---
 pkgs/by-name/ki/kitty-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-bin/package.nix b/pkgs/by-name/ki/kitty-bin/package.nix
index 8134ef3142d2..da8ebdd60767 100644
--- a/pkgs/by-name/ki/kitty-bin/package.nix
+++ b/pkgs/by-name/ki/kitty-bin/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kitty-bin";
-  version = "0.49.2";
+  version = "0.51.1";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/kovidgoyal/kitty/releases/download/v${finalAttrs.version}/kitty-${finalAttrs.version}.dmg";
-    hash = "sha256-5SS4lBRdict2tYTjqWkRlq5Wv6MdUThKRKp3QlK3zvc=";
+    hash = "sha256-ehxJIQPX5f+CU1G92hgzvfb5XTPanhriLlL2HMXsAT4=";
   };
 
   nativeBuildInputs = [ _7zz ];
