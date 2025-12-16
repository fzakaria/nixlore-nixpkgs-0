From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fclones: add progrm_jarvis to maintainers
Date: Tue, 16 Dec 2025 13:00:31 +0000
Message-ID: <471338.patch.3cff87593ddc@nixpkgs.nixlore.dev>
In-Reply-To: <471338@nixpkgs.nixlore.dev>
References: <471338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471338/commits/3cff87593ddc1d01610724fc04ea8ca8e04ddefc
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fclones/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fc/fclones/package.nix b/pkgs/by-name/fc/fclones/package.nix
index a3dfe702b57e..46ccf35daf95 100644
--- a/pkgs/by-name/fc/fclones/package.nix
+++ b/pkgs/by-name/fc/fclones/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       cyounkins
+      progrm_jarvis
     ];
     mainProgram = "fclones";
   };
