From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcms: 2.19.1 -> 2.20
Date: Thu, 05 Nov 2026 03:13:07 +0000
Message-ID: <583439.patch.7b006ea319ac@nixpkgs.nixlore.dev>
In-Reply-To: <583439@nixpkgs.nixlore.dev>
References: <583439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583439/commits/7b006ea319ac9781881cd320040da03cc7bb2f00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcms2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lc/lcms2/package.nix b/pkgs/by-name/lc/lcms2/package.nix
index d07d8ca7ffa4..fb82d2e5a87c 100644
--- a/pkgs/by-name/lc/lcms2/package.nix
+++ b/pkgs/by-name/lc/lcms2/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lcms2";
-  version = "2.19.1";
+  version = "2.20";
 
   src = fetchurl {
     url = "mirror://sourceforge/lcms/lcms2-${version}.tar.gz";
-    hash = "sha256-v8VPe6tZ+8khASAUqAMuTLpKvUbbR9RrdkFqjAsoFcg=";
+    hash = "sha256-GP9VBPqcyKKx81kRgNkOrRbIoup45TBSO0bqtw4cprk=";
   };
 
   outputs = [
