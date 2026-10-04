From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snell: remove myself from maintainers
Date: Sun, 04 Oct 2026 06:51:07 +0000
Message-ID: <570079.patch.93ff38e43698@nixpkgs.nixlore.dev>
In-Reply-To: <570079@nixpkgs.nixlore.dev>
References: <570079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570079/commits/93ff38e43698e57ad571ab4ecafbefe7272a4ffd
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snell/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
index d4a331bb0937..40a4878fcaa1 100644
--- a/pkgs/by-name/sn/snell/package.nix
+++ b/pkgs/by-name/sn/snell/package.nix
@@ -64,9 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = with lib.maintainers; [
-      mlyxshi
-    ];
+    maintainers = [ ];
     mainProgram = "snell-server";
   };
 })
