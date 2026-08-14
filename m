From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intercal: 0.34 -> 0.35
Date: Fri, 14 Aug 2026 00:40:54 +0000
Message-ID: <552482.patch.fde913023321@nixpkgs.nixlore.dev>
In-Reply-To: <552482@nixpkgs.nixlore.dev>
References: <552482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552482/commits/fde9130233216882fbff0c26af26dd157d57acc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intercal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intercal/package.nix b/pkgs/by-name/in/intercal/package.nix
index 1366dd0b7d2d..ad86423ede8b 100644
--- a/pkgs/by-name/in/intercal/package.nix
+++ b/pkgs/by-name/in/intercal/package.nix
@@ -13,11 +13,11 @@
 stdenv.mkDerivation rec {
 
   pname = "intercal";
-  version = "0.34";
+  version = "0.35";
 
   src = fetchurl {
     url = "http://catb.org/esr/intercal/intercal-${version}.tar.gz";
-    hash = "sha256-fvYUjDUd9mhGbi3L15UXci+RwzyqORWVcTfzgzcfjVU=";
+    hash = "sha256-tV6O3GjiUXoGepAnZuL1e5e1AlU/3LritaskY7pY8OE=";
   };
 
   postPatch = ''
