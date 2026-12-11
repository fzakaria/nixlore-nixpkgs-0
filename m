From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dumbpipe: add kangazero as maintainer
Date: Fri, 11 Dec 2026 07:55:20 +0000
Message-ID: <600662.patch.41125719e7af@nixpkgs.nixlore.dev>
In-Reply-To: <600662@nixpkgs.nixlore.dev>
References: <600662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600662/commits/41125719e7af9f8357663df8743b9706b10b82d6
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dumbpipe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dumbpipe/package.nix b/pkgs/by-name/du/dumbpipe/package.nix
index 4a23b6cd5a97..742326bb5a1e 100644
--- a/pkgs/by-name/du/dumbpipe/package.nix
+++ b/pkgs/by-name/du/dumbpipe/package.nix
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kangazero ];
     mainProgram = "dumbpipe";
   };
 })
