From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-snapshotter: 0.2.1 -> 0.3.0
Date: Fri, 22 Aug 2025 01:52:57 +0000
Message-ID: <435744.patch.68a0b569d803@nixpkgs.nixlore.dev>
In-Reply-To: <435744@nixpkgs.nixlore.dev>
References: <435744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435744/commits/68a0b569d8034be69b2f382dbf3580e306a66b75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-snapshotter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-snapshotter/package.nix b/pkgs/by-name/ni/nix-snapshotter/package.nix
index e6bee45d0b3b..a77ec1f168c4 100644
--- a/pkgs/by-name/ni/nix-snapshotter/package.nix
+++ b/pkgs/by-name/ni/nix-snapshotter/package.nix
@@ -6,13 +6,13 @@
 }:
 
 let
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "pdtpartners";
     repo = "nix-snapshotter";
     rev = "v${version}";
-    hash = "sha256-TCZdXCmnqCPsd3PjLv/LDSKJhTspLliL0DE+c/XP9BY=";
+    hash = "sha256-sE5/KCQfgMW1Mkgx8FaecY1f6dcjRfE3z4yYsQjhrRc=";
   };
 
   nix-snapshotter-lib = callPackage "${src}/package.nix" { };
@@ -21,7 +21,7 @@ in
 buildGoModule {
   pname = "nix-snapshotter";
   inherit version src;
-  vendorHash = "sha256-QBLePOnfsr6I19ddyZNSFDih6mCaZ/NV2Qz1B1pSHxs=";
+  vendorHash = "sha256-mWMkDALQ3QvDxgw1Nf0bgWYqeOFDUYKg3UNurNJdD9I=";
   passthru = { inherit (nix-snapshotter-lib) buildImage; };
 
   meta = {
