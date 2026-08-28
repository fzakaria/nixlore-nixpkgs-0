From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deff: 0.2.4 -> 0.4.2
Date: Fri, 28 Aug 2026 06:55:18 +0000
Message-ID: <557267.patch.832b3278b90b@nixpkgs.nixlore.dev>
In-Reply-To: <557267@nixpkgs.nixlore.dev>
References: <557267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557267/commits/832b3278b90bb6c895f2109e02bae46deea7e996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deff/package.nix b/pkgs/by-name/de/deff/package.nix
index cffa10481393..ad26ab5d8ec8 100644
--- a/pkgs/by-name/de/deff/package.nix
+++ b/pkgs/by-name/de/deff/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deff";
-  version = "0.2.4";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "flamestro";
     repo = "deff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CZl9KDeBVo8qgYZNgQST8ThBwA7C6WjG3Dn1IE2nw7g=";
+    hash = "sha256-dB3j6seUSGG3hrl3gY6EIjQLDUbHiXJGeVDq9dmAanw=";
   };
 
-  cargoHash = "sha256-rjt4513Cs3tDM3XJ+Qx4E2ECCowGBq6zAqaxRtvGNVg=";
+  cargoHash = "sha256-agNQs0X2o8qQdeRkwMbYdvReNPSFCnIlYDnSxBvnduo=";
 
   passthru.updateScript = nix-update-script { };
 
