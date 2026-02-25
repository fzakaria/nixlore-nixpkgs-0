From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bazaar: 0.7.8 -> 0.7.15
Date: Wed, 25 Feb 2026 02:44:11 +0000
Message-ID: <493892.patch.f1e25ec47769@nixpkgs.nixlore.dev>
In-Reply-To: <493892@nixpkgs.nixlore.dev>
References: <493892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493892/commits/f1e25ec47769b1feb134e1d800f02e400dd28a25
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 573a087aa29f..d520e1896418 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -18,9 +18,12 @@
   libdex,
   libglycin,
   libglycin-gtk4,
+  libproxy,
   libsoup_3,
   libxmlb,
+  libxml2,
   libyaml,
+  malcontent,
   md4c,
   webkitgtk_6_0,
   libsecret,
@@ -29,18 +32,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.7.8";
+  version = "0.7.15";
 
   src = fetchFromGitHub {
     owner = "kolunmi";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s3NKRh1xUcLXVGWm0oYY4fVX7t7+bZIZ2jAYe1W0LKA=";
+    hash = "sha256-+52W2iU8rdzN4cCxjkKe80qAbvyeqkvDYRRIiBB5yCg=";
   };
 
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
+    libxml2
     meson
     ninja
     pkg-config
@@ -58,9 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin
     libglycin-gtk4
     glycin-loaders
+    libproxy
     libsoup_3
     libxmlb
     libyaml
+    malcontent
     md4c
     webkitgtk_6_0
     libsecret
