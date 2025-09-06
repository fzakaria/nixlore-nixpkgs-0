From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vim: add missing word in description
Date: Sat, 06 Sep 2025 15:29:28 +0000
Message-ID: <440692.patch.c9862604f0a0@nixpkgs.nixlore.dev>
In-Reply-To: <440692@nixpkgs.nixlore.dev>
References: <440692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440692/commits/c9862604f0a077ce4aff62c261bfcfeffd99b84d
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index c3efcd0a54dc..6a6cd0a90966 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -10,7 +10,7 @@ let
 in
 {
   options.programs.vim = {
-    enable = lib.mkEnableOption "Vi IMproved, an advanced text";
+    enable = lib.mkEnableOption "Vi IMproved, an advanced text editor";
 
     defaultEditor = lib.mkEnableOption "vim as the default editor";
 
