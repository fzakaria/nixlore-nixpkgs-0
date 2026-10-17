From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.optuna: add sarahec as maintainer
Date: Sat, 17 Oct 2026 20:34:03 +0000
Message-ID: <575385.patch.ef45450248a4@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/ef45450248a4afeabeb51710e039ce4095b319b8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optuna/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index c235f5d347a2..1d7cd86b5b56 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -171,7 +171,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://optuna.org/";
     changelog = "https://github.com/optuna/optuna/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      natsukium
+      sarahec
+    ];
     mainProgram = "optuna";
   };
 })
