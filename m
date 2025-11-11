From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5-mpi: 1.14.6 -> 2.0.0
Date: Tue, 11 Nov 2025 01:22:56 +0000
Message-ID: <460532.patch.a176f143d42c@nixpkgs.nixlore.dev>
In-Reply-To: <460532@nixpkgs.nixlore.dev>
References: <460532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460532/commits/a176f143d42c83f4dc084c2464177d210a560db4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 5ffe4f810dcd..3b926a70a089 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -31,7 +31,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "1.14.6";
+  version = "2.0.0";
   pname =
     "hdf5"
     + lib.optionalString cppSupport "-cpp"
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     owner = "HDFGroup";
     repo = "hdf5";
     rev = "hdf5_${version}";
-    hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
+    hash = "sha256-V6kiEybjJ7lPb4U4ys2X+pItBTeTax7Brl3pAOtqErQ=";
   };
 
   passthru = {
