From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-nixos: pytest-cov -> pytest-cov-stub
Date: Sun, 01 Mar 2026 10:41:42 +0000
Message-ID: <495486.patch.9f64638a56b8@nixpkgs.nixlore.dev>
In-Reply-To: <495486@nixpkgs.nixlore.dev>
References: <495486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495486/commits/9f64638a56b893da2af35ac4aa89257cdb3d5659
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-nixos/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index bbd230a89457..01a95a6342ff 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     anthropic
     pytestCheckHook
     pytest-asyncio
-    pytest-cov
+    pytest-cov-stub
     python-dotenv
   ];
 
