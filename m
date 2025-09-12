From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: fix meta.mainProgram
Date: Fri, 12 Sep 2025 22:04:22 +0000
Message-ID: <442493.patch.530b79aa4131@nixpkgs.nixlore.dev>
In-Reply-To: <442493@nixpkgs.nixlore.dev>
References: <442493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442493/commits/530b79aa41318d78645ed9e7b4cbb796f9928a21
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
