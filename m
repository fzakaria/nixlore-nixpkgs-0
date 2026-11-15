From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flix: 0.79.0 -> 0.80.0
Date: Sun, 15 Nov 2026 13:02:23 +0000
Message-ID: <588588.patch.780041d0d37e@nixpkgs.nixlore.dev>
In-Reply-To: <588588@nixpkgs.nixlore.dev>
References: <588588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588588/commits/780041d0d37e8f4a0bfa4b52ce87046234a58f0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flix/package.nix b/pkgs/by-name/fl/flix/package.nix
index 0b49f49aedd0..f38ab9deba0f 100644
--- a/pkgs/by-name/fl/flix/package.nix
+++ b/pkgs/by-name/fl/flix/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "flix";
-  version = "0.79.0";
+  version = "0.80.0";
 
   src = fetchurl {
     url = "https://github.com/flix/flix/releases/download/v${version}/flix.jar";
-    sha256 = "sha256-j60qoJVnp+2rzEP0EB+mGZEx3ywikp4AHIdlnXZPbc8=";
+    sha256 = "sha256-Dp3sHpMHGtpeq6Lhh0mfCIC1dOfk72KTfW8xxmHB/aA=";
   };
 
   dontUnpack = true;
