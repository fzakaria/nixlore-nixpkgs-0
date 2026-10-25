From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solo2-cli: add maintainer
Date: Sun, 25 Oct 2026 02:35:16 +0000
Message-ID: <578605.patch.4bdcf8f676ab@nixpkgs.nixlore.dev>
In-Reply-To: <578605@nixpkgs.nixlore.dev>
References: <578605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578605/commits/4bdcf8f676ab8cb3bbc6169af8303841a9a4bf7c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solo2-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/solo2-cli/package.nix b/pkgs/by-name/so/solo2-cli/package.nix
index f321561ea00d..25eb23630a63 100644
--- a/pkgs/by-name/so/solo2-cli/package.nix
+++ b/pkgs/by-name/so/solo2-cli/package.nix
@@ -54,7 +54,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ]; # either at your option
-    maintainers = with lib.maintainers; [ lukegb ];
+    maintainers = with lib.maintainers; [
+      magicquark
+      lukegb
+    ];
     mainProgram = "solo2";
   };
 })
