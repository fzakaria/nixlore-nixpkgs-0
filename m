From: "Boldi Koller" <boldi.koller@wtss.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbvisualizer: 25.1.5 -> 25.2.6
Date: Mon, 22 Dec 2025 13:58:23 +0000
Message-ID: <473295.patch.9dc775818009@nixpkgs.nixlore.dev>
In-Reply-To: <473295@nixpkgs.nixlore.dev>
References: <473295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473295/commits/9dc775818009db7a3749735c84b10778596204ae
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbvisualizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
index b39849ebe237..ffcfa1424829 100644
--- a/pkgs/by-name/db/dbvisualizer/package.nix
+++ b/pkgs/by-name/db/dbvisualizer/package.nix
@@ -13,7 +13,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "25.1.5";
+  version = "25.2.6";
 
   src =
     let
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     fetchurl {
       url = "https://www.dbvis.com/product_download/dbvis-${finalAttrs.version}/media/dbvis_linux_${underscoreVersion}.tar.gz";
-      hash = "sha256-PLYolzwQa9xj6z+r/8jS9tbiR8zVTQKOhtJJBN8dNhI=";
+      hash = "sha256-yiL0FFkSntwLy/oOkiDQKTvTOUrtbv/9kV+1nLZtMB0=";
     };
 
   strictDeps = true;
