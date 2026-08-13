From: "Aaqa Ishtyaq" <aaqaishtyaq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iay: 0.5.0 -> 0.5.1
Date: Thu, 13 Aug 2026 18:10:08 +0000
Message-ID: <552369.patch.450869dd17ee@nixpkgs.nixlore.dev>
In-Reply-To: <552369@nixpkgs.nixlore.dev>
References: <552369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552369/commits/450869dd17ee6784f09cb2ac1e0abcc4fc8df408
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ia/iay/package.nix b/pkgs/by-name/ia/iay/package.nix
index 2d88bcd11621..4c1a3e101e9f 100644
--- a/pkgs/by-name/ia/iay/package.nix
+++ b/pkgs/by-name/ia/iay/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iay";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "aaqaishtyaq";
     repo = "iay";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-H0h3ChS+B8+Pnet8rNQIkpr4k/t7P2hYrS06dademUU=";
+    hash = "sha256-eb5J+9AFKU/rQEcwHrVNIaQXAsOqfmI8JPKfNMsTGrg=";
   };
 
-  cargoHash = "sha256-66bhmIk/YCweL9GquPpObkkl2Sn45IlU2HqnKn43294=";
+  cargoHash = "sha256-Ma/gv2x5hm+pa5AW+FnRiD7ueIz76dCOFhAvX1P/nlM=";
 
   nativeBuildInputs = [ pkg-config ];
 
