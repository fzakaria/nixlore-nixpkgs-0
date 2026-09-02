From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.e2b-code-interpreter: add mishushakov to maintainers
Date: Wed, 02 Sep 2026 23:15:49 +0000
Message-ID: <559318.patch.69d0ebb61a02@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/69d0ebb61a02cb68de58855efc2c31226e8eb6b6
X-GitHub-Login: raducu427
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
