From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wandb: add GaetanLepage to maintainers
Date: Fri, 16 Oct 2026 21:34:09 +0000
Message-ID: <574994.patch.45ec9893ffea@nixpkgs.nixlore.dev>
In-Reply-To: <574994@nixpkgs.nixlore.dev>
References: <574994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574994/commits/45ec9893ffea1314bd04c19f1eaa66e2cf097929
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 84cfc4c3fedf..c19607a3e26a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -483,7 +483,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/wandb/wandb";
     changelog = "https://github.com/wandb/wandb/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ samuela ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      samuela
+    ];
     mainProgram = "wandb";
     broken = wandb-symon.meta.broken || wandb-core.meta.broken;
   };
