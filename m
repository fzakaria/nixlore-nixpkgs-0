From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.fastmcp-slim: mark broken
Date: Fri, 16 Oct 2026 22:08:06 +0000
Message-ID: <575004.patch.1a8290e9d823@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004/commits/1a8290e9d823778e9ea6aea1d204f620ce9330ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp-slim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index 3aa2ce687315..c58b8f66d55c 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -172,6 +172,7 @@ buildPythonPackage (finalAttrs: {
   doCheck = pythonAtLeast "3.14";
 
   meta = {
+    broken = lib.versionAtLeast mcp.version "2";
     description = "Dependency-slim FastMCP package";
     changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
