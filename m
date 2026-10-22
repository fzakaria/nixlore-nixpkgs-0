From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endlessh-go: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 11:57:41 +0000
Message-ID: <577330.patch.d7bdd8978335@nixpkgs.nixlore.dev>
In-Reply-To: <577330@nixpkgs.nixlore.dev>
References: <577330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577330/commits/d7bdd8978335d2fa8ce01ccecc6ca1b06ff055b0
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

endlessh-go has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/en/endlessh-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/endlessh-go/package.nix b/pkgs/by-name/en/endlessh-go/package.nix
index 89b0647bc23c..57cfecc50ff9 100644
--- a/pkgs/by-name/en/endlessh-go/package.nix
+++ b/pkgs/by-name/en/endlessh-go/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/shizunge/endlessh-go";
     changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
     mainProgram = "endlessh-go";
   };
 })
