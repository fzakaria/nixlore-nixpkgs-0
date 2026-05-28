From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headphones-toolbox: 0.0.7 -> test-tauri-v2-2
Date: Thu, 28 May 2026 11:51:53 +0000
Message-ID: <525188.patch.4f85b36a0324@nixpkgs.nixlore.dev>
In-Reply-To: <525188@nixpkgs.nixlore.dev>
References: <525188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525188/commits/4f85b36a0324b7b907f5d3ad9101144577dea8b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headphones-toolbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
index d5e6b9565523..c98d595f9557 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "headphones-toolbox";
-  version = "0.0.7";
+  version = "test-tauri-v2-2";
   tag = "test-tauri-v2-2";
 
   src = fetchFromGitHub {
