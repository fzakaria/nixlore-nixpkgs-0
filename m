From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfreehand: 0.1.3 -> 0.1.4
Date: Sat, 19 Sep 2026 06:52:55 +0000
Message-ID: <564803.patch.a4be9f5f0ee9@nixpkgs.nixlore.dev>
In-Reply-To: <564803@nixpkgs.nixlore.dev>
References: <564803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564803/commits/a4be9f5f0ee9956c867ab8413e3281c99b3adf7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfreehand/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfreehand/package.nix b/pkgs/by-name/li/libfreehand/package.nix
index 056f52cbfe49..2903f738e34d 100644
--- a/pkgs/by-name/li/libfreehand/package.nix
+++ b/pkgs/by-name/li/libfreehand/package.nix
@@ -15,11 +15,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfreehand";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchzip {
     url = "https://dev-www.libreoffice.org/src/libfreehand/libfreehand-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZcvG00JP3BoFv1PIeAhZyr7t1zANhTVluBZQqEbWCvY=";
+    hash = "sha256-zIH6zx0TI+tP9odEuW5ZP42jzfXWcGCIj5XbsSibLN8=";
   };
 
   nativeBuildInputs = [
