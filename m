From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-time: 2.6.0 -> 2.7.0
Date: Thu, 10 Dec 2026 13:35:11 +0000
Message-ID: <600350.patch.e2a06d8d1fdc@nixpkgs.nixlore.dev>
In-Reply-To: <600350@nixpkgs.nixlore.dev>
References: <600350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600350/commits/e2a06d8d1fdc7f46ac03f302cf9f35ea6e2b0463
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-time/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
index fe8fe6108fcc..be8fdd21f689 100644
--- a/pkgs/by-name/mc/mcp-server-time/package.nix
+++ b/pkgs/by-name/mc/mcp-server-time/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-time";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fX12VKFA4fdEaUVCnLjgHtPlReTGIoIUZtxE4NNA5uc=";
+    hash = "sha256-cqwLeXPUvDR/4HMYhJYJG0Ny4kpKKz8G7nJqIGUkPr4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/time/";
