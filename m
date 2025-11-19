From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddcutil: update hash
Date: Wed, 19 Nov 2025 06:04:21 +0000
Message-ID: <463099.patch.d4fac877e51c@nixpkgs.nixlore.dev>
In-Reply-To: <463099@nixpkgs.nixlore.dev>
References: <463099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463099/commits/d4fac877e51c67fd9ce86a2b2341fc88beac8e57
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddcutil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddcutil/package.nix b/pkgs/by-name/dd/ddcutil/package.nix
index 4a7dd9b47f33..2b9c094dd597 100644
--- a/pkgs/by-name/dd/ddcutil/package.nix
+++ b/pkgs/by-name/dd/ddcutil/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.ddcutil.com/tarballs/ddcutil-${version}.tar.gz";
-    hash = "sha256-KTChTw80jARrghtbJAcksC5H0ElOTrkICBkexVW+K3M=";
+    hash = "sha256-e24U+z1VHctBJbbw++R6FvpMo/egi0GWO+mOUOwjQiM=";
   };
 
   nativeBuildInputs = [
