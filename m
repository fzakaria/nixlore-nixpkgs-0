From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mcp: add anish to maintainers
Date: Thu, 01 Oct 2026 00:47:42 +0000
Message-ID: <568831.patch.52cf62805496@nixpkgs.nixlore.dev>
In-Reply-To: <568831@nixpkgs.nixlore.dev>
References: <568831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568831/commits/52cf62805496e1ba08cc860321e36c51ba64b9f1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/mcp/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mcp/common.nix b/pkgs/development/python-modules/mcp/common.nix
index 25a45816fec5..4bb9fddff2c7 100644
--- a/pkgs/development/python-modules/mcp/common.nix
+++ b/pkgs/development/python-modules/mcp/common.nix
@@ -5,6 +5,7 @@
     homepage = "https://github.com/modelcontextprotocol/python-sdk";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      anish
       bryanhonof
     ];
   };
