From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.perfanno-nvim: remove empty override
Date: Wed, 03 Sep 2025 08:33:45 +0000
Message-ID: <439783.patch.ce3a3af7c0c2@nixpkgs.nixlore.dev>
In-Reply-To: <439783@nixpkgs.nixlore.dev>
References: <439783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439783/commits/ce3a3af7c0c2007e488ea468618edc7b98e9844f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 16015c11c3dd..027432079d70 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2912,12 +2912,6 @@ assertNoAdditions {
     ];
   });
 
-  perfanno-nvim = super.perfanno-nvim.overrideAttrs (old: {
-    meta = old.meta // {
-      maintainers = with lib.maintainers; [ fredeb ];
-    };
-  });
-
   persisted-nvim = super.persisted-nvim.overrideAttrs {
     nvimSkipModules = [
       # /lua/persisted/init.lua:44: attempt to index upvalue 'config' (a nil value)
