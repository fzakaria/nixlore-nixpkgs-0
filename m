From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lhapdf: 6.5.5 -> 6.5.6
Date: Sat, 07 Mar 2026 00:54:00 +0000
Message-ID: <497411.patch.d6698468791f@nixpkgs.nixlore.dev>
In-Reply-To: <497411@nixpkgs.nixlore.dev>
References: <497411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497411/commits/d6698468791fc57c66b98493278698ea76895d38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lh/lhapdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lh/lhapdf/package.nix b/pkgs/by-name/lh/lhapdf/package.nix
index b108443dd603..2ab933a92217 100644
--- a/pkgs/by-name/lh/lhapdf/package.nix
+++ b/pkgs/by-name/lh/lhapdf/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lhapdf";
-  version = "6.5.5";
+  version = "6.5.6";
 
   src = fetchurl {
     url = "https://www.hepforge.org/archive/lhapdf/LHAPDF-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-ZB1eoJQreeREfhXlozSR/zxwMtcdYYEZk14UrSf146U=";
+    sha256 = "sha256-a4t+ONwmqXeiT1oyEhW3BUwUpEadBBNNcMuTqGDu7qc=";
   };
 
   # The Apple SDK only exports locale_t from xlocale.h whereas glibc
