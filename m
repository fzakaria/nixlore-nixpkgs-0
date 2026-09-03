From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] gcr_4: 4.4.0.1 -> 4.4.1
Date: Thu, 03 Sep 2026 11:49:52 +0000
Message-ID: <559510.patch.d8642792417c@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/d8642792417c5ab7c4ca56c842732cd1b6b6d574
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gcr/-/compare/4.4.0.1...4.4.1
---
 pkgs/by-name/gc/gcr_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcr_4/package.nix b/pkgs/by-name/gc/gcr_4/package.nix
index 229d8e89d4a4..a9c67ba19438 100644
--- a/pkgs/by-name/gc/gcr_4/package.nix
+++ b/pkgs/by-name/gc/gcr_4/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcr";
-  version = "4.4.0.1";
+  version = "4.4.1";
 
   __structuredAttrs = true;
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor finalAttrs.version}/gcr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DDw0Hkn59PJTKkiEUJgEGQoMJmPmEgNguymMXRdKgJg=";
+    hash = "sha256-xEQsFdQzDxeh9RlN8IxXaHevaEEqslIURqk71eJMkxs=";
   };
 
   strictDeps = true;
