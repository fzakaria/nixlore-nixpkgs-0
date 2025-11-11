From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5-threadsafe: 1.14.6 -> 2.1.0
Date: Tue, 11 Nov 2025 01:28:00 +0000
Message-ID: <460534.patch.ed7f7b7b55ad@nixpkgs.nixlore.dev>
In-Reply-To: <460534@nixpkgs.nixlore.dev>
References: <460534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460534/commits/ed7f7b7b55ad4c9a3287637e1060c835b87e3548
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 9434865d8e2c..34b07d407175 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -31,7 +31,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "1.14.6";
+  version = "2.1.0";
   pname =
     "hdf5"
     + lib.optionalString cppSupport "-cpp"
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     owner = "HDFGroup";
     repo = "hdf5";
     rev = "hdf5_${version}";
-    hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
+    hash = "sha256-ujZJRZyQ7bpbbwALzxTNobeVsAWNv+hxqj/H26Z4NtA=";
   };
 
   passthru = {
