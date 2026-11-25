From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cert-x-gen: 1.8.0 -> 1.9.2
Date: Wed, 25 Nov 2026 22:10:52 +0000
Message-ID: <593316.patch.62c88349baea@nixpkgs.nixlore.dev>
In-Reply-To: <593316@nixpkgs.nixlore.dev>
References: <593316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593316/commits/62c88349baea73161ccd23919c6c0929037d4eff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cert-x-gen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cert-x-gen/package.nix b/pkgs/by-name/ce/cert-x-gen/package.nix
index ab2ecb922add..107e3145a721 100644
--- a/pkgs/by-name/ce/cert-x-gen/package.nix
+++ b/pkgs/by-name/ce/cert-x-gen/package.nix
@@ -19,13 +19,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cert-x-gen";
-  version = "1.8.0";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "Bugb-Technologies";
     repo = "cert-x-gen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fMHxpZWH4ZL1RKAuMtjm3IIN1HV2GkMJYKiR20M5feA=";
+    hash = "sha256-a08Im1jCtFExi0MsiwKmQhi4LolWFMx5hAqpG3kMaHI=";
   };
 
   __structuredAttrs = true;
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patchShebangs tests/fixtures
   '';
 
-  cargoHash = "sha256-nagrum6fJCJTqTJnb9vhxV1dtGGHglE6gcCJf7SUBI4=";
+  cargoHash = "sha256-TEDyiRwkoIt3reMfN6ZZE8/+KT0/Z4aRtGPjdPisDos=";
 
   nativeBuildInputs = [ pkg-config ];
 
