From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.e2b-code-interpreter: add mishushakov to maintainers
Date: Mon, 27 Jul 2026 13:51:49 +0000
Message-ID: <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
In-Reply-To: <546306@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306/commits/a6fab829cda183816432b31979723a05fef85256
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/e2b-code-interpreter/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
index 160471bb5d1b..3a4afdab7a73 100644
--- a/pkgs/development/python-modules/e2b-code-interpreter/default.nix
+++ b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
@@ -66,6 +66,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/e2b-dev/code-interpreter/tree/main/python";
     changelog = "https://github.com/e2b-dev/code-interpreter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mishushakov
+    ];
   };
 })
