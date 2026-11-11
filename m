From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morgen: 4.1.0 -> 4.1.4
Date: Wed, 11 Nov 2026 20:21:20 +0000
Message-ID: <586889.patch.2b676b8f14db@nixpkgs.nixlore.dev>
In-Reply-To: <586889@nixpkgs.nixlore.dev>
References: <586889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586889/commits/2b676b8f14db801ae2c6c46d5129ed357fbee52e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morgen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morgen/package.nix b/pkgs/by-name/mo/morgen/package.nix
index 1a8e0697a110..e4464564c5f9 100644
--- a/pkgs/by-name/mo/morgen/package.nix
+++ b/pkgs/by-name/mo/morgen/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation rec {
   pname = "morgen";
-  version = "4.1.0";
+  version = "4.1.4";
 
   src = fetchurl {
     name = "morgen-${version}.deb";
     url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
-    hash = "sha256-3QbcakFRpMVwOevCzkPzSOHrVJsFANqYCmHLOJPpWvE=";
+    hash = "sha256-Z66Ug3qk26tUjhmwC7zZXxk6JzPrzxqk3ATtwfvJEvs=";
   };
 
   nativeBuildInputs = [
