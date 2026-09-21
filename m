From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] samply: adopt
Date: Mon, 21 Sep 2026 12:49:18 +0000
Message-ID: <565527.patch.ea9fbf975da8@nixpkgs.nixlore.dev>
In-Reply-To: <565527@nixpkgs.nixlore.dev>
References: <565527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565527/commits/ea9fbf975da8f199cae466ba5345e1315be6baa8
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt the package as part of #458096. Add novalkun to maintainers; nix-update-script and versionCheckHook were already present.

Assisted-by: opencode (deepseek-flash)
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
