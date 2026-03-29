From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nomino: add progrm_jarvis to maintainers
Date: Sun, 29 Mar 2026 13:04:14 +0000
Message-ID: <504682.patch.1cd388b49d65@nixpkgs.nixlore.dev>
In-Reply-To: <504682@nixpkgs.nixlore.dev>
References: <504682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504682/commits/1cd388b49d659ce74798fb6447a6c90bdf9a69a2
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomino/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nomino/package.nix b/pkgs/by-name/no/nomino/package.nix
index e48a00837396..30b6e86f5363 100644
--- a/pkgs/by-name/no/nomino/package.nix
+++ b/pkgs/by-name/no/nomino/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit # or
       asl20
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "nomino";
   };
 })
