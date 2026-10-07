From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-dbus-proxy: 0.1.8 -> 0.1.9
Date: Wed, 07 Oct 2026 04:14:17 +0000
Message-ID: <571173.patch.23379963d01d@nixpkgs.nixlore.dev>
In-Reply-To: <571173@nixpkgs.nixlore.dev>
References: <571173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571173/commits/23379963d01dfaf0a234516b0fbe67f3e7bc8eae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92f30c10a72bbfde3647222dab0c1e1ace5dbcb5)
---
 pkgs/by-name/xd/xdg-dbus-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-dbus-proxy/package.nix b/pkgs/by-name/xd/xdg-dbus-proxy/package.nix
index e580314238f5..d60804551d99 100644
--- a/pkgs/by-name/xd/xdg-dbus-proxy/package.nix
+++ b/pkgs/by-name/xd/xdg-dbus-proxy/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-dbus-proxy";
-  version = "0.1.8";
+  version = "0.1.9";
 
   src = fetchurl {
     url = "https://github.com/flatpak/xdg-dbus-proxy/releases/download/${finalAttrs.version}/xdg-dbus-proxy-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tmML0k+BYbDiVG0qy7AUo7Mkn1wNdfKoY63omLkDTT0=";
+    hash = "sha256-VFDdpYbsO7PKcJ0xHoRUh4g/qjsJz1YmCNfoT0MR3O0=";
   };
 
   nativeBuildInputs = [
