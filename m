From: "Ronan-Alexandre Cherrueau" <RonanCherrueau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.zenburn: add license
Date: Mon, 11 May 2026 12:12:47 +0000
Message-ID: <519018.patch.ff43a3c43a85@nixpkgs.nixlore.dev>
In-Reply-To: <519018@nixpkgs.nixlore.dev>
References: <519018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519018/commits/ff43a3c43a85b972495043995d3391d0ddb0d141
X-GitHub-Login: rcherrueau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #516769
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c759a6e3d6db..f6a09e7ed277 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5729,6 +5729,12 @@ assertNoAdditions {
     ];
   };
 
+  zenburn = super.zenburn.overrideAttrs (old: {
+    meta = old.meta // {
+      license = lib.licenses.gpl3Only;
+    };
+  });
+
   zig-vim = super.zig-vim.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.mit;
