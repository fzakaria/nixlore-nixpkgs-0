From: =?utf-8?q?Mart=C3=ADn_Alpuente?= <git@martinalpuente.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobra-cli: fix changelog url
Date: Thu, 10 Sep 2026 17:38:58 +0000
Message-ID: <561961.patch.1dc6a6dfd762@nixpkgs.nixlore.dev>
In-Reply-To: <561961@nixpkgs.nixlore.dev>
References: <561961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561961/commits/1dc6a6dfd76250668f26214e82401a9201afa088
X-GitHub-Login: martinalpuente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobra-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cobra-cli/package.nix b/pkgs/by-name/co/cobra-cli/package.nix
index 8093d89b4811..b872ea694b53 100644
--- a/pkgs/by-name/co/cobra-cli/package.nix
+++ b/pkgs/by-name/co/cobra-cli/package.nix
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
     description = "Cobra CLI tool to generate applications and commands";
     mainProgram = "cobra-cli";
     homepage = "https://github.com/spf13/cobra-cli/";
-    changelog = "https://github.com/spf13/cobra-cli/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/spf13/cobra-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.afl20;
     maintainers = [ lib.maintainers.ivankovnatsky ];
   };
