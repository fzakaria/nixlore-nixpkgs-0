From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vassal: 3.8.0 -> 3.8.4
Date: Wed, 18 Nov 2026 16:08:40 +0000
Message-ID: <589975.patch.1bdf1b07c0d9@nixpkgs.nixlore.dev>
In-Reply-To: <589975@nixpkgs.nixlore.dev>
References: <589975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589975/commits/1bdf1b07c0d931a8772a18ad64f1812394e84e3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vassal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vassal/package.nix b/pkgs/by-name/va/vassal/package.nix
index 2081142d21f6..19c4c9506856 100644
--- a/pkgs/by-name/va/vassal/package.nix
+++ b/pkgs/by-name/va/vassal/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "VASSAL";
-  version = "3.8.0";
+  version = "3.8.4";
 
   src = fetchzip {
     url = "https://github.com/vassalengine/vassal/releases/download/${version}/${pname}-${version}-linux.tar.bz2";
-    sha256 = "sha256-ahzy5T/jyYRYk8InUrjOT+6pGGpOvxEpHSzsB4xt/LA=";
+    sha256 = "sha256-GYncvpeC+TgrjslQMXI8nnfqxJPrLkgc2fLvqKuwMaM=";
   };
 
   buildInputs = [
