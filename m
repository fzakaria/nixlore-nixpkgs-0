From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosegarden: 26.06 -> 26.12
Date: Thu, 03 Dec 2026 01:32:56 +0000
Message-ID: <596881.patch.656d41af7cf2@nixpkgs.nixlore.dev>
In-Reply-To: <596881@nixpkgs.nixlore.dev>
References: <596881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596881/commits/656d41af7cf245027cd7a738c56c02b8c0b084bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosegarden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rosegarden/package.nix b/pkgs/by-name/ro/rosegarden/package.nix
index 573ab63a9d18..84d460c0d7d5 100644
--- a/pkgs/by-name/ro/rosegarden/package.nix
+++ b/pkgs/by-name/ro/rosegarden/package.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rosegarden";
-  version = "26.06";
+  version = "26.12";
 
   src = fetchurl {
     url = "mirror://sourceforge/rosegarden/rosegarden-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-ddnwHGqkbRoIwawp7jdeSqsdzbZw+3IwqeacCUWNO9k=";
+    sha256 = "sha256-QvPFPM0CKC/3uoojKgAwnerMzkAlNbEgntnTTW6LAtc=";
   };
 
   postPhase = ''
