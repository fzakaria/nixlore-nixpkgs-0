From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] samply: adopt
Date: Thu, 15 Oct 2026 12:53:25 +0000
Message-ID: <574445.patch.7a0edaa2f1b3@nixpkgs.nixlore.dev>
In-Reply-To: <574445@nixpkgs.nixlore.dev>
References: <574445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574445/commits/7a0edaa2f1b38a410653aa2c581a688c6f6c56e2
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt the package as part of #458096. Add novalkun to maintainers; nix-update-script and versionCheckHook were already present.

Assisted-by: opencode (deepseek-flash)
(cherry picked from commit ea9fbf975da8f199cae466ba5345e1315be6baa8)
---
 pkgs/by-name/sa/samply/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samply/package.nix b/pkgs/by-name/sa/samply/package.nix
index cd6e8cf43277..df30b65d0784 100644
--- a/pkgs/by-name/sa/samply/package.nix
+++ b/pkgs/by-name/sa/samply/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ novalkun ];
     mainProgram = "samply";
   };
 })
