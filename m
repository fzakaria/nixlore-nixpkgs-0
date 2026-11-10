From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microbin: add novalkun as maintainer
Date: Tue, 10 Nov 2026 14:26:50 +0000
Message-ID: <586145.patch.09314181065d@nixpkgs.nixlore.dev>
In-Reply-To: <586145@nixpkgs.nixlore.dev>
References: <586145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586145/commits/09314181065d4815995002f3acfef755d3af9cde
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/microbin/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microbin/package.nix b/pkgs/by-name/mi/microbin/package.nix
index b1f8934f90c7..2e494f2f915c 100644
--- a/pkgs/by-name/mi/microbin/package.nix
+++ b/pkgs/by-name/mi/microbin/package.nix
@@ -44,8 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/szabodanika/microbin";
     changelog = "https://github.com/szabodanika/microbin/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = [
-    ];
+    maintainers = with lib.maintainers; [ novalkun ];
     mainProgram = "microbin";
   };
 })
