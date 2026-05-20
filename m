From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixtract: 0.3.0 -> 0.4.0
Date: Wed, 20 May 2026 14:33:57 +0000
Message-ID: <522250.patch.1fee819e48e4@nixpkgs.nixlore.dev>
In-Reply-To: <522250@nixpkgs.nixlore.dev>
References: <522250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522250/commits/1fee819e48e41bfdc456a9d50ced7363d0e397af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtract/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixtract/package.nix b/pkgs/by-name/ni/nixtract/package.nix
index ab0ccc7b7399..9c035b5a6106 100644
--- a/pkgs/by-name/ni/nixtract/package.nix
+++ b/pkgs/by-name/ni/nixtract/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixtract";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "tweag";
     repo = "nixtract";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-36ciPNSlB1LU+UXP8MLakrBRRqbyiVFN8Jp/JbCe1OY=";
+    hash = "sha256-g3+To12sWJnBd/XHzd5Hj4Bqpy8dxvpP6KUScD7xdc4=";
   };
 
-  cargoHash = "sha256-vG661ZXL87FiMy8yLOI7cagvunhzJhAsBR+VF6RfBxU=";
+  cargoHash = "sha256-u0T9L5F6LQUfqaH49YZwnpPCbsPbRewCjk/mQ17CLdM=";
 
   nativeBuildInputs = [ pkg-config ];
 
