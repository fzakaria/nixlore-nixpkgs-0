From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.wayland-protocols: 1.49 -> 1.50
Date: Thu, 29 Oct 2026 17:52:57 +0000
Message-ID: <580612.patch.6da511d6e13f@nixpkgs.nixlore.dev>
In-Reply-To: <580612@nixpkgs.nixlore.dev>
References: <580612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580612/commits/6da511d6e13ff7d3824ab91dbb33eaa8bac0b42a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-protocols/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-protocols/package.nix b/pkgs/by-name/wa/wayland-protocols/package.nix
index 3aeaf002b5dd..37bb14ecce2b 100644
--- a/pkgs/by-name/wa/wayland-protocols/package.nix
+++ b/pkgs/by-name/wa/wayland-protocols/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayland-protocols";
-  version = "1.49";
+  version = "1.50";
 
   doCheck =
     stdenv.hostPlatform == stdenv.buildPlatform
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/wayland/${finalAttrs.pname}/-/releases/${finalAttrs.version}/downloads/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-7EyPdJQtbf96zotM5HZPDvn/YYqTXZdOp37e4q0kCxQ=";
+    hash = "sha256-RGDCDPz2i5lKXuIG7RX8Ga0xLxbJYHUYboOw4/SqSKU=";
   };
 
   postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
