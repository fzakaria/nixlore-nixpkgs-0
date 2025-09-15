From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpic: 2024.01.01 -> 2025.08.01
Date: Mon, 15 Sep 2025 12:53:05 +0000
Message-ID: <443150.patch.086337ac02c4@nixpkgs.nixlore.dev>
In-Reply-To: <443150@nixpkgs.nixlore.dev>
References: <443150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443150/commits/086337ac02c4d3673a4e4d8dfb430aa9e3f12b68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpic/package.nix b/pkgs/by-name/dp/dpic/package.nix
index fb5acef4157d..55a089b22602 100644
--- a/pkgs/by-name/dp/dpic/package.nix
+++ b/pkgs/by-name/dp/dpic/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dpic";
-  version = "2024.01.01";
+  version = "2025.08.01";
 
   src = fetchurl {
     url = "https://ece.uwaterloo.ca/~aplevich/dpic/${pname}-${version}.tar.gz";
-    sha256 = "sha256-FhkBrJr4bXMFUSuhtWSUBPtMgDoPqwYmJ8w8WJWthy8=";
+    sha256 = "sha256-Dzj1wekVGIJsssbpViSzkNGAjvrcBAL4ORFRLwznJsM=";
   };
 
   # The prefix passed to configure is not used.
