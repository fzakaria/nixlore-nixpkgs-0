From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.corePlugins: set pname and version instead of name
Date: Tue, 11 Aug 2026 08:18:56 +0000
Message-ID: <551394.patch.5352f3d4e707@nixpkgs.nixlore.dev>
In-Reply-To: <551394@nixpkgs.nixlore.dev>
References: <551394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551394/commits/5352f3d4e70770be09f040054b91f2e8e5adc606
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/corePlugins.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/corePlugins.nix b/pkgs/applications/editors/vim/plugins/corePlugins.nix
index dde152b0837e..ff8a1da415b3 100644
--- a/pkgs/applications/editors/vim/plugins/corePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/corePlugins.nix
@@ -4,7 +4,8 @@
 final: prev: {
 
   corePlugins = symlinkJoin {
-    name = "core-vim-plugins";
+    pname = "core-vim-plugins";
+    version = "0";
     paths = with final; [
       # plugin managers
       lazy-nvim
