From: "Ben Kuhn" <ben@ben-kuhn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: use --set-default for GDK_BACKEND X11
Date: Mon, 13 Apr 2026 18:18:24 +0000
Message-ID: <509657.patch.b66ff3f363c8@nixpkgs.nixlore.dev>
In-Reply-To: <509657@nixpkgs.nixlore.dev>
References: <509657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509657/commits/b66ff3f363c888d3e14cbed22fe5fce43215e33f
X-GitHub-Login: ben-kuhn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index c1880e18077a..985e1e6409c4 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -227,6 +227,7 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }"
       --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+      --set-default GDK_BACKEND x11
       --set FONTCONFIG_FILE "${fontsConf}"
       ${lib.optionalString withNvidiaGLWorkaround ''
         --set __GLX_VENDOR_LIBRARY_NAME mesa
