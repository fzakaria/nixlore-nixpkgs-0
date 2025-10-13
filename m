From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.tumbler: 4.20.0 -> 4.20.1
Date: Mon, 13 Oct 2025 15:55:53 +0000
Message-ID: <451712.patch.9b69d4f3be42@nixpkgs.nixlore.dev>
In-Reply-To: <451712@nixpkgs.nixlore.dev>
References: <451712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451712/commits/9b69d4f3be4249d06fba25284f1fcda5d3965e80
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/tumbler/-/compare/tumbler-4.20.0...tumbler-4.20.1
---
 pkgs/desktops/xfce/core/tumbler/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index 4a569bbbfb09..ff7b9cceda6e 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   mkXfceDerivation,
-  fetchpatch,
   ffmpegthumbnailer,
   gdk-pixbuf,
   glib,
@@ -22,19 +21,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "tumbler";
-  version = "4.20.0";
+  version = "4.20.1";
 
-  sha256 = "sha256-GmEMdG8Ikd4Tq/1ntCHiN0S7ehUXqzMX7OtXsycLd6E=";
-
-  patches = [
-    # Fixes PDF previews staying low resolution
-    # https://gitlab.xfce.org/xfce/tumbler/-/merge_requests/35
-    (fetchpatch {
-      name = "only-use-embedded-pdf-thumbnail-if-resolution-suffices.patch";
-      url = "https://gitlab.xfce.org/xfce/tumbler/-/commit/69a704e0f4e622861ce4007f6f3f4f6f6b962689.patch";
-      hash = "sha256-aFJoWWzTaikqCw6C1LH+BFxst/uKkOGT1QK9Mx8/8/c=";
-    })
-  ];
+  sha256 = "sha256-p4lAFNvCakqrsDa2FP0xbc/khx6eYqAlHwWkk8yEB7Y=";
 
   buildInputs = [
     libxfce4util
