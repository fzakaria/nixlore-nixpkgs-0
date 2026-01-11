From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] time: adopt
Date: Sun, 11 Jan 2026 18:46:16 +0000
Message-ID: <479113.patch.71f7cfedd778@nixpkgs.nixlore.dev>
In-Reply-To: <479113@nixpkgs.nixlore.dev>
References: <479113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479113/commits/71f7cfedd778866fe195bd2fb9a4edcc09553709
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/time/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
index cd49f0f89850..6f444565df0b 100644
--- a/pkgs/by-name/ti/time/package.nix
+++ b/pkgs/by-name/ti/time/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchurl,
 }:
 
@@ -41,5 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/time/";
     platforms = lib.platforms.unix;
     mainProgram = "time";
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
   };
 })
