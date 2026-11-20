From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coc-yank: adopt
Date: Fri, 20 Nov 2026 03:29:02 +0000
Message-ID: <590723.patch.82d5e2caf8b3@nixpkgs.nixlore.dev>
In-Reply-To: <590723@nixpkgs.nixlore.dev>
References: <590723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590723/commits/82d5e2caf8b3e337827e1e83118bfecda876d70d
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-yank/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-yank/package.nix b/pkgs/by-name/co/coc-yank/package.nix
index d9294efbbe4f..6a2b42dc0750 100644
--- a/pkgs/by-name/co/coc-yank/package.nix
+++ b/pkgs/by-name/co/coc-yank/package.nix
@@ -57,6 +57,6 @@ buildNpmPackage (finalAttrs: {
     description = "Yank highlight and persist yank history support for vim";
     homepage = "https://github.com/neoclide/coc-yank";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
