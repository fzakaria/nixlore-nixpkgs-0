From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio6: 6.1 -> 6.1.1
Date: Sat, 12 Sep 2026 10:18:48 +0000
Message-ID: <562549.patch.577934841320@nixpkgs.nixlore.dev>
In-Reply-To: <562549@nixpkgs.nixlore.dev>
References: <562549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562549/commits/577934841320e759215a6889a8aeb26fca3f157b
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwig-studio6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
index 54319ab1bb0e..c7da2e5332d0 100644
--- a/pkgs/by-name/bi/bitwig-studio6/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio6/package.nix
@@ -38,12 +38,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwig-studio6";
-  version = "6.1";
+  version = "6.1.1";
 
   src = fetchurl {
     name = "bitwig-studio-${finalAttrs.version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux";
-    hash = "sha256-dJbwn8JNHuSZ/lKQV4zoSbbthDdHl4J7hhmOZ5AdA2M=";
+    hash = "sha256-FBe0R6YW4IS1OPvCwWseQvJnn7OrPn1uZ0v/GKRIIYE=";
   };
 
   strictDeps = true;
