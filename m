From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-swag: 1.16.4 -> 1.16.5
Date: Fri, 25 Jul 2025 11:38:22 +0000
Message-ID: <428292.patch.e84cdcc19b64@nixpkgs.nixlore.dev>
In-Reply-To: <428292@nixpkgs.nixlore.dev>
References: <428292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428292/commits/e84cdcc19b640858920afa55e9f98640d1711396
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-swag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-swag/package.nix b/pkgs/by-name/go/go-swag/package.nix
index 7193d56ba312..2b025bec8771 100644
--- a/pkgs/by-name/go/go-swag/package.nix
+++ b/pkgs/by-name/go/go-swag/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "go-swag";
-  version = "1.16.4";
+  version = "1.16.5";
 
   src = fetchFromGitHub {
     owner = "swaggo";
     repo = "swag";
     rev = "v${version}";
-    sha256 = "sha256-wqBT7uan5XL51HHDGINRH9NTb1tybF44d/rWRxl6Lak=";
+    sha256 = "sha256-7JnXJ6hx03BBSD1DzO5zrzhlcWOdSQb6GHlXO5bA3Ac=";
   };
 
-  vendorHash = "sha256-6L5LzXtYjrA/YKmNEC/9dyiHpY/8gkH/CvW0JTo+Bwc=";
+  vendorHash = "sha256-P3WH4SrGL4Ejn4U34EEJA21Fne/UlOWg8jiI94Bp7Ms=";
 
   subPackages = [ "cmd/swag" ];
 
