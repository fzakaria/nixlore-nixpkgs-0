From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gthumb: 4.0.2 -> 4.0.3
Date: Sun, 22 Nov 2026 21:21:53 +0000
Message-ID: <591860.patch.05e9442605b6@nixpkgs.nixlore.dev>
In-Reply-To: <591860@nixpkgs.nixlore.dev>
References: <591860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591860/commits/05e9442605b65e860af81439095c8aa17451726d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gthumb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index 6afe699257fc..bd203c944a39 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gthumb";
-  version = "4.0.2";
+  version = "4.0.3";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gthumb/${lib.versions.majorMinor finalAttrs.version}/gthumb-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-E82dbOERJiwl9P8yW/Num4Bu7C2bUL48RZzC5p1Lv2k=";
+    sha256 = "sha256-N9F8jqsAELAB16bNp3bYHHP7Fpq8KPmpMOCvxXrIl40=";
   };
 
   strictDeps = true;
