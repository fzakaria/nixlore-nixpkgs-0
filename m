From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretspec-ffi: 0.19.0 -> 0.19.1
Date: Sat, 22 Aug 2026 17:18:28 +0000
Message-ID: <555451.patch.417e07653534@nixpkgs.nixlore.dev>
In-Reply-To: <555451@nixpkgs.nixlore.dev>
References: <555451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555451/commits/417e07653534ada4c1ed62929efdbfbe9379999a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretspec-ffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secretspec-ffi/package.nix b/pkgs/by-name/se/secretspec-ffi/package.nix
index 0957ecafb696..2b863cb04a5d 100644
--- a/pkgs/by-name/se/secretspec-ffi/package.nix
+++ b/pkgs/by-name/se/secretspec-ffi/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "secretspec-ffi";
-  version = "0.19.0";
+  version = "0.19.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cachix";
     repo = "secretspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u6zfPsyLoktLQTE8OEDhK0GtiogOw/3ML4zpDVhSrX0=";
+    hash = "sha256-sEr7RtfJhk1f2tOv+ICIEcVHDTYi/VAGKyLcgPeEuKI=";
   };
 
-  cargoHash = "sha256-ogeNTp94FJv7p+eZgrLUK1i63VCHiqHd7BsP+jDMHVc=";
+  cargoHash = "sha256-65XNSpyL9FSVDMfL+TIeh1LJssrvpNVXsP+8jFcCXs0=";
 
   nativeBuildInputs = [ cargo-c ];
 
