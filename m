From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: fix meta.mainProgram
Date: Sat, 20 Sep 2025 17:04:29 +0000
Message-ID: <444700.patch.ebd1ea3aad06@nixpkgs.nixlore.dev>
In-Reply-To: <444700@nixpkgs.nixlore.dev>
References: <444700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444700/commits/ebd1ea3aad061d105cc44ac0f065048f3543403c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 530b79aa41318d78645ed9e7b4cbb796f9928a21)
---
 pkgs/by-name/al/alcom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index bc2cba3bcfd2..f4905db6beda 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -71,6 +71,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Scrumplex ];
     broken = stdenv.hostPlatform.isDarwin;
-    mainProgram = "alcom";
+    mainProgram = "ALCOM";
   };
 }
