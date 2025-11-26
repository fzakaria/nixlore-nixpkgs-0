From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weblate: add missing typelib for cairo
Date: Wed, 26 Nov 2025 16:38:17 +0000
Message-ID: <465298.patch.91d3482f2479@nixpkgs.nixlore.dev>
In-Reply-To: <465298@nixpkgs.nixlore.dev>
References: <465298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465298/commits/91d3482f24790c8e23aa1e6282e3185235184a61
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 10f23f721c9b..f2625af2956f 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -8,6 +8,7 @@
   librsvg,
   gdk-pixbuf,
   glib,
+  gobject-introspection,
   borgbackup,
   writeText,
   nixosTests,
@@ -154,6 +155,7 @@ python.pkgs.buildPythonApplication rec {
     librsvg
     gdk-pixbuf
     glib
+    gobject-introspection
   ];
   makeWrapperArgs = [ "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\"" ];
 
