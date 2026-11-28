From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brutespray: add kamadorueda to maintainers
Date: Sat, 28 Nov 2026 02:59:11 +0000
Message-ID: <594438.patch.40eb6360ed19@nixpkgs.nixlore.dev>
In-Reply-To: <594438@nixpkgs.nixlore.dev>
References: <594438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594438/commits/40eb6360ed19ce7f6030920db0617c526567a436
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/br/brutespray/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index 4b09140dbe06..3b74ded763a2 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     '';
     changelog = "https://github.com/x90skysn3k/brutespray/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "brutespray";
   };
 })
