From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.17.2 -> 1.17.3
Date: Wed, 02 Dec 2026 14:21:36 +0000
Message-ID: <596625.patch.1fd47d39b239@nixpkgs.nixlore.dev>
In-Reply-To: <596625@nixpkgs.nixlore.dev>
References: <596625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596625/commits/1fd47d39b2396a0774bf6fadfc6fdd0e75ddab13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index f2f2006eea5c..8d88ae593552 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -16,17 +16,17 @@
 let
   package = buildGoModule rec {
     pname = "terraform";
-    version = "1.17.2";
+    version = "1.17.3";
 
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
       tag = "v${version}";
-      hash = "sha256-3BAhqhFJISNV4d6tFDim2lx2um/wpfOhCd8+nVtyOsk=";
+      hash = "sha256-BAaRGiCmRVt2iiB3jDM3oKs4FWFdNtT5llpMmiNTMQ8=";
     };
 
     proxyVendor = true; # darwin/linux hash mismatch
-    vendorHash = "sha256-u+Ydn08/+9xLXVOiUFI5C/XlCk9LUsO668nlR5jVXtQ=";
+    vendorHash = "sha256-lZTvnHO1PSboNZNEmp8eRIBOR10ilsZ/lsPcTm8JUCo=";
 
     patches = [
       ./provider-path-0_15.patch
