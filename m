From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] ratman: fix homepage
Date: Fri, 25 Sep 2026 22:33:54 +0000
Message-ID: <566990.patch.7140d07833d2@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/7140d07833d27127c80fe4e0ed99ed2c43618b84
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ratman/package.nix b/pkgs/by-name/ra/ratman/package.nix
index 0c7e2422d2a7..47fc1f35d1c6 100644
--- a/pkgs/by-name/ra/ratman/package.nix
+++ b/pkgs/by-name/ra/ratman/package.nix
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Modular decentralised peer-to-peer packet router and associated tools";
-    homepage = "https://git.irde.st/we/irdest";
+    homepage = "https://codeberg.org/irdest/irdest";
     platforms = lib.platforms.unix;
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ spacekookie ];
