From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.fff-nvim: cargoCheckFlags -> cargoTestFlags
Date: Mon, 19 Oct 2026 19:05:40 +0000
Message-ID: <576073.patch.0c8ad7a88c88@nixpkgs.nixlore.dev>
In-Reply-To: <576073@nixpkgs.nixlore.dev>
References: <576073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576073/commits/0c8ad7a88c88674008d96be830e523bf458841a0
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index 2d7f43118148..72f7c234bd93 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -33,7 +33,7 @@ let
       "zlob"
     ];
 
-    cargoCheckFlags = [
+    cargoTestFlags = [
       "-p"
       "fff-nvim"
       "--features"
