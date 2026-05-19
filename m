From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headphones-toolbox: 0.0.7 -> 0.0.6
Date: Tue, 19 May 2026 23:11:16 +0000
Message-ID: <522099.patch.80009b766bb9@nixpkgs.nixlore.dev>
In-Reply-To: <522099@nixpkgs.nixlore.dev>
References: <522099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522099/commits/80009b766bb914518e5d6bede1c085a0b1facb41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headphones-toolbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
index d5e6b9565523..2da0f5fcf874 100644
--- a/pkgs/by-name/he/headphones-toolbox/package.nix
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "headphones-toolbox";
-  version = "0.0.7";
+  version = "0.0.6";
   tag = "test-tauri-v2-2";
 
   src = fetchFromGitHub {
