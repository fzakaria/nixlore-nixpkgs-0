From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tree-sitter-grammars.tree-sitter-go-template-helm: override lang ident to tree_sitter_helm
Date: Wed, 27 May 2026 15:15:22 +0000
Message-ID: <524887.patch.0fb50782eaae@nixpkgs.nixlore.dev>
In-Reply-To: <524887@nixpkgs.nixlore.dev>
References: <524887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524887/commits/0fb50782eaaeec68f82128faeb7a128a77b4370a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tree-sitter-grammars/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
index e84085a6ab25..c2ab41f35662 100644
--- a/pkgs/development/python-modules/tree-sitter-grammars/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
@@ -33,6 +33,7 @@ let
   # of overrides ensures the binding can find the correct symbol
   langIdentOverrides = {
     tree_sitter_org_nvim = "tree_sitter_org";
+    tree_sitter_go_template_helm = "tree_sitter_helm";
   };
   langIdent = langIdentOverrides.${snakeCaseName} or snakeCaseName;
 in
