From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igv: 2.19.8 -> 2.19.9
Date: Sat, 21 Nov 2026 12:46:13 +0000
Message-ID: <591274.patch.04bd25b218c8@nixpkgs.nixlore.dev>
In-Reply-To: <591274@nixpkgs.nixlore.dev>
References: <591274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591274/commits/04bd25b218c8ccb89e0368c2619d1f0438ea59dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/igv/package.nix b/pkgs/by-name/ig/igv/package.nix
index 073f969113b6..fe44f26e5ca1 100644
--- a/pkgs/by-name/ig/igv/package.nix
+++ b/pkgs/by-name/ig/igv/package.nix
@@ -10,10 +10,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "igv";
-  version = "2.19.8";
+  version = "2.19.9";
   src = fetchzip {
     url = "https://data.broadinstitute.org/igv/projects/downloads/${lib.versions.majorMinor finalAttrs.version}/IGV_${finalAttrs.version}.zip";
-    sha256 = "sha256-WVf/y0+Hk3OIz+hlCTJ81Ui/s6vthFLJWLuBJAOGzaQ=";
+    sha256 = "sha256-ZOHhNA/IOUayawlUo4KBT2uVIlCqpuqYh5mexX2VsLo=";
   };
 
   installPhase = ''
