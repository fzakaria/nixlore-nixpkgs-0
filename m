From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] oxlint: add iamanaws as maintainer
Date: Sat, 27 Dec 2025 23:43:33 +0000
Message-ID: <474668.patch.28c0293ddefc@nixpkgs.nixlore.dev>
In-Reply-To: <474668@nixpkgs.nixlore.dev>
References: <474668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474668/commits/28c0293ddefca6f36dd5b2f82aa1e2e3f338377e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
(cherry picked from commit 1a99ca5f243703781452de93e84d8a54457bb74b)
---
 pkgs/by-name/ox/oxlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index f604e36a4aec..22215b1749b2 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/oxc-project/oxc";
     changelog = "https://github.com/oxc-project/oxc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "oxlint";
   };
 })
