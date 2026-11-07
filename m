From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsnow: 3.9.9 -> 3.9.10
Date: Sat, 07 Nov 2026 20:37:13 +0000
Message-ID: <584678.patch.623ace056e40@nixpkgs.nixlore.dev>
In-Reply-To: <584678@nixpkgs.nixlore.dev>
References: <584678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584678/commits/623ace056e40a6f75cacdb6d46c62c1fb3bffa2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsnow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index 783323c2c725..ca468160b865 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -15,11 +15,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xsnow";
-  version = "3.9.9";
+  version = "3.9.10";
 
   src = fetchurl {
     url = "https://ratrabbit.nl/downloads/xsnow/xsnow-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-rm4j6xGSnD/ZIMMDR0Gy/+YYDSLacb59F2JaSJja084=";
+    sha256 = "sha256-f8X21xtdN6qbiDAeZJzNW73yJrQi/6dkHz4vbInwCiE=";
   };
 
   nativeBuildInputs = [
