From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 24.1.13 -> 26.0.99.901
Date: Fri, 28 Aug 2026 06:55:42 +0000
Message-ID: <557268.patch.f24298e125e1@nixpkgs.nixlore.dev>
In-Reply-To: <557268@nixpkgs.nixlore.dev>
References: <557268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557268/commits/f24298e125e14169a4b998423729538a44d66faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index b608821cbfc5..77a56c1fa1ee 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -56,11 +56,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwayland";
-  version = "24.1.13";
+  version = "26.0.99.901";
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xwayland-${finalAttrs.version}.tar.xz";
-    hash = "sha256-FzrqPW95YJFkwEUo4cjkybYPzVk5HDydrUZnKX1yf7Y=";
+    hash = "sha256-nV/A3+xm4hDV34HPn+lQv7poVhP0SMY5QRAgdkEqOkc=";
   };
 
   postPatch = ''
