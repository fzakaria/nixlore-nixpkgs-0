From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rtkit: update licenses
Date: Sat, 03 Jan 2026 14:32:09 +0000
Message-ID: <476610.patch.ad8cd9453bae@nixpkgs.nixlore.dev>
In-Reply-To: <476610@nixpkgs.nixlore.dev>
References: <476610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476610/commits/ad8cd9453bae2cfd4cd44f8caa6e1c21cf5b1686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a91ea075b9f99c21376b005b3cababe51403c015)
---
 pkgs/by-name/rt/rtkit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index c95ad16d5283..0bd91913be6f 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -63,9 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Daemon that hands out real-time priority to processes";
     mainProgram = "rtkitctl";
     license = with lib.licenses; [
-      gpl3
-      bsd0
-    ]; # lib is bsd license
+      gpl3Plus
+      mit
+    ];
     platforms = lib.platforms.linux;
   };
 })
