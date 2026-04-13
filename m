From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] zls: set __structuredAttrs
Date: Mon, 13 Apr 2026 20:40:42 +0000
Message-ID: <509719.patch.278d50f1344f@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719/commits/278d50f1344ff9b279e6a395927fc3d6cb5005bc
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zls/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 01ef1c709b6d..c11969c66225 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -19,6 +19,8 @@ let
       "${finalAttrs.deps}"
     ];
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Zig LSP implementation + Zig Language Server";
       mainProgram = "zls";
