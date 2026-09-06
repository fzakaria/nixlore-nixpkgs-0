From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.tsc-nvim: migrate to typescript 7
Date: Sun, 06 Sep 2026 13:01:37 +0000
Message-ID: <560541.patch.8aa19ad3b557@nixpkgs.nixlore.dev>
In-Reply-To: <560541@nixpkgs.nixlore.dev>
References: <560541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560541/commits/8aa19ad3b5570fae3380cf3241eef68e9c8cbaa6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c6c91d99a4ad..8320ae529322 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -48,7 +48,7 @@
   stylish-haskell,
   tabnine,
   tmux,
-  typescript_5,
+  typescript_7,
   typescript-language-server,
   vim,
   which,
@@ -4719,7 +4719,7 @@ assertNoAdditions {
     postPatch = ''
       substituteInPlace lua/tsc/utils.lua --replace-fail \
       'bin_name = bin_name or "tsc"' \
-      'bin_name = bin_name or "${typescript_5}/bin/tsc"'
+      'bin_name = bin_name or "${typescript_7}/bin/tsc"'
     '';
 
     # Unit test
