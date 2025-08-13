From: "Matt" <mattdef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/by-name/ru/rustrland/package.nix
Date: Wed, 13 Aug 2025 22:17:32 +0000
Message-ID: <433510.patch.4b164d211aa9@nixpkgs.nixlore.dev>
In-Reply-To: <433510@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510/commits/4b164d211aa98b9d1db51e136335a011a69925ac
X-GitHub-Login: mattdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/ru/rustrland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
index b5a18ee82c54..908c6f1d71c9 100644
--- a/pkgs/by-name/ru/rustrland/package.nix
+++ b/pkgs/by-name/ru/rustrland/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = pkgs.fetchFromGitHub {
     owner = "mattdef";
     repo = "rustrland";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-sT4XSYrBxjVTd+xMcCqi24k/TbIRX4p8lEgrf/Wj1z8=";
   };
 
