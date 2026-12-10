From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed formatting with 'nix fmt'
Date: Thu, 10 Dec 2026 19:36:50 +0000
Message-ID: <600468.patch.feae0688687b@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/feae0688687b206ff09064ea276ba27e2f0f693a
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d4579c927eb1..4a28a6133993 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3347,6 +3347,10 @@ assertNoAdditions {
     };
   });
 
+  nvim-dap-rego = super.nvim-dap-rego.overrideAttrs {
+    dependencies = [ self.nvim-dap ];
+  };
+
   nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {
     buildPhase = ''
       runHook preBuild
@@ -3356,10 +3360,6 @@ assertNoAdditions {
     '';
   });
 
-  nvim-dap-rego = super.nvim-dap-rego.overrideAttrs {
-    dependencies = [ self.nvim-dap ];
-  };
-
   nvim-dap-rr = super.nvim-dap-rr.overrideAttrs {
     dependencies = [ self.nvim-dap ];
   };
