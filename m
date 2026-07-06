From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.nvim-test: fix unstable version date
Date: Mon, 06 Jul 2026 21:23:31 +0000
Message-ID: <539079.patch.e4c90f911525@nixpkgs.nixlore.dev>
In-Reply-To: <539079@nixpkgs.nixlore.dev>
References: <539079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539079/commits/e4c90f9115250eaa317775e67f2f84777f646558
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normalize the generated unstable version so the vim plugin updater can parse the package set.
---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d1c14b6c16ab..4af663df2bc6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13690,7 +13690,7 @@ final: prev: {
 
   nvim-test = buildVimPlugin {
     pname = "nvim-test";
-    version = "1.4.1-unstable-2026-7-2";
+    version = "1.4.1-unstable-2026-07-02";
     src = fetchFromGitHub {
       owner = "klen";
       repo = "nvim-test";
