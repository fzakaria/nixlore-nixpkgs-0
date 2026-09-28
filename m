From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] gcr_4: 4.4.0.1 -> 4.4.1
Date: Mon, 28 Sep 2026 13:37:24 +0000
Message-ID: <567877.patch.1fac263e866f@nixpkgs.nixlore.dev>
In-Reply-To: <567877@nixpkgs.nixlore.dev>
References: <567877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567877/commits/1fac263e866f6f868101fd2c2a45dc6a76aea361
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gcr/-/compare/4.4.0.1...4.4.1

Not-cherry-picked-because: GNOME 50.5 will only reach stable
---
 pkgs/by-name/gc/gcr_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcr_4/package.nix b/pkgs/by-name/gc/gcr_4/package.nix
index 9527d9837cb0..b02b0e882006 100644
--- a/pkgs/by-name/gc/gcr_4/package.nix
+++ b/pkgs/by-name/gc/gcr_4/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcr";
-  version = "4.4.0.1";
+  version = "4.4.1";
 
   outputs = [
     "out"
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor finalAttrs.version}/gcr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DDw0Hkn59PJTKkiEUJgEGQoMJmPmEgNguymMXRdKgJg=";
+    hash = "sha256-xEQsFdQzDxeh9RlN8IxXaHevaEEqslIURqk71eJMkxs=";
   };
 
   strictDeps = true;
