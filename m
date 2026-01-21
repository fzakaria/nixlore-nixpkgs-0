From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] songrec: 0.4.3 -> 0.5.0
Date: Wed, 21 Jan 2026 13:36:29 +0000
Message-ID: <482278.patch.f33f93f6c44e@nixpkgs.nixlore.dev>
In-Reply-To: <482278@nixpkgs.nixlore.dev>
References: <482278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482278/commits/f33f93f6c44e6362f214949e88b38d96f987e2a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/songrec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/songrec/package.nix b/pkgs/by-name/so/songrec/package.nix
index 7561f4291c34..16ad3bd37329 100644
--- a/pkgs/by-name/so/songrec/package.nix
+++ b/pkgs/by-name/so/songrec/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "songrec";
-  version = "0.4.3";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "marin-m";
     repo = "songrec";
     rev = version;
-    hash = "sha256-pTonrxlYvfuLRKMXW0Lao4KCoNFlMzE9rH+hwpa60JY=";
+    hash = "sha256-i+uzC/zglKP0qBhUvmcF6+mCCUSxWpLiPxyIYpghI7s=";
   };
 
-  cargoHash = "sha256-wSRn1JY067RVqGGdiox87+zRb2/2OMcvKLYZE1QUs/s=";
+  cargoHash = "sha256-3l5jjnOsEJ575nbSSn6XPhO/EYwjHPgmbw7lpbULUHA=";
 
   nativeBuildInputs = [ pkg-config ];
 
