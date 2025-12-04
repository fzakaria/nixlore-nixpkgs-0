From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] contour: switch to catch2
Date: Thu, 04 Dec 2025 06:54:51 +0000
Message-ID: <467748.patch.adf98cfd1813@nixpkgs.nixlore.dev>
In-Reply-To: <467748@nixpkgs.nixlore.dev>
References: <467748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467748/commits/adf98cfd18130c4b28cc23b20c54bb2fb9a3c748
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contour/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index df7d41f4883b..a84487764082 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -13,7 +13,7 @@
   qt6,
   pcre,
   boost,
-  catch2_3,
+  catch2,
   fmt,
   microsoft-gsl,
   range-v3,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qt5compat
     pcre
     boost
-    catch2_3
+    catch2
     fmt
     microsoft-gsl
     range-v3
