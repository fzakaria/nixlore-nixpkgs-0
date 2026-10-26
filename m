From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 334 -> 335
Date: Mon, 26 Oct 2026 01:43:37 +0000
Message-ID: <579043.patch.779519f42239@nixpkgs.nixlore.dev>
In-Reply-To: <579043@nixpkgs.nixlore.dev>
References: <579043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579043/commits/779519f422390d029610e648400db2b11c2d8f45
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://diffoscope.org/news/diffoscope-335-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index aad669458bf1..50a92830e0aa 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "334";
+  version = "335";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-3fBgV4f3POKeuqAsHw3zoHv7Ub9d+IL4zytEWUhmv8A=";
+    hash = "sha256-p75RLa6IHlUqBlkp/lQT8LCZUUQrM9TGuhlC5HB2mwg=";
   };
 
   outputs = [
