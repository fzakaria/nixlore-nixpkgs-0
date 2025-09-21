From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: fix meta.mainProgram
Date: Sun, 21 Sep 2025 08:06:58 +0000
Message-ID: <444895.patch.110a05c388ea@nixpkgs.nixlore.dev>
In-Reply-To: <444895@nixpkgs.nixlore.dev>
References: <444895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444895/commits/110a05c388ea310b88d40d31884129dee87e2c38
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 530b79aa41318d78645ed9e7b4cbb796f9928a21)
---
 pkgs/by-name/al/alcom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index d704d50058e1..2552d83ff769 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -71,6 +71,6 @@ rustPackages_1_88.rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Scrumplex ];
     broken = stdenv.hostPlatform.isDarwin;
-    mainProgram = "alcom";
+    mainProgram = "ALCOM";
   };
 }
