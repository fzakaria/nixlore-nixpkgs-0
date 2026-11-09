From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] losslesscut: 3.70.2-unstable-2026-10-24 -> 3.70.2
Date: Mon, 09 Nov 2026 21:23:21 +0000
Message-ID: <585698.patch.a663d37d68e7@nixpkgs.nixlore.dev>
In-Reply-To: <585698@nixpkgs.nixlore.dev>
References: <585698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585698/commits/a663d37d68e77596a896b40a0a323cdc8958b41c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 89284c0148c9..702768a91eda 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
-  version = "3.70.2-unstable-2026-10-24";
+  version = "3.70.2";
 
   src = fetchFromGitHub {
     owner = "mifi";
