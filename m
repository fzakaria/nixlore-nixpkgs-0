From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] markitdown: add malik as maintainer
Date: Sun, 08 Feb 2026 13:29:35 +0000
Message-ID: <488333.patch.eb5d1d9cc021@nixpkgs.nixlore.dev>
In-Reply-To: <488333@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333/commits/eb5d1d9cc02174bf32998d26e728577142e9ba01
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markitdown-mcp/package.nix             | 2 +-
 pkgs/development/python-modules/markitdown/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index dfa3c3f5d1a3..3524793235d6 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/microsoft/markitdown/tree/main/packages/markitdown-mcp";
     changelog = "https://github.com/microsoft/markitdown/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ malik ];
+    maintainers = python3Packages.markitdown.meta.maintainers;
     mainProgram = "markitdown-mcp";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
index cffa8aa21a21..2f7313d2c79b 100644
--- a/pkgs/development/python-modules/markitdown/default.nix
+++ b/pkgs/development/python-modules/markitdown/default.nix
@@ -107,6 +107,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/microsoft/markitdown";
     changelog = "https://github.com/microsoft/markitdown/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ malik ];
   };
 })
