From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] evans: fix homepage
Date: Sun, 20 Sep 2026 03:09:50 +0000
Message-ID: <565116.patch.8e61cc2fd087@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/8e61cc2fd0879f4a071d992809a9cd98d4d588db
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evans/package.nix b/pkgs/by-name/ev/evans/package.nix
index 5d66dfad7e8f..2cf754f8119a 100644
--- a/pkgs/by-name/ev/evans/package.nix
+++ b/pkgs/by-name/ev/evans/package.nix
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "More expressive universal gRPC client";
     mainProgram = "evans";
-    homepage = "https://evans.syfm.me/";
+    homepage = "https://github.com/ktr0731/evans";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ diogox ];
   };
