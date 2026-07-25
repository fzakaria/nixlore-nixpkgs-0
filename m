From: "Saad Nadeem" <saadndm.sn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sidekick-nvim: remove optional runtime dependency
Date: Sat, 25 Jul 2026 11:37:41 +0000
Message-ID: <545579.patch.05ed05e4a8d7@nixpkgs.nixlore.dev>
In-Reply-To: <545579@nixpkgs.nixlore.dev>
References: <545579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545579/commits/05ed05e4a8d713ce3e7410718bcda99e6d203396
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index aee1f1aa5955..2c3810f69808 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -78,8 +78,6 @@
   lsof,
   # Preview-nvim dependencies
   md-tui,
-  # sidekick-nvim dependencies
-  copilot-language-server,
   # sved dependencies
   glib,
   gobject-introspection,
@@ -4098,10 +4096,6 @@ assertNoAdditions {
   });
 
   sidekick-nvim = super.sidekick-nvim.overrideAttrs {
-    runtimeDeps = [
-      copilot-language-server
-    ];
-
     nvimSkipModules = [
       "sidekick.docs"
     ];
