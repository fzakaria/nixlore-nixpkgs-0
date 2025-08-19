From: "m3l6h" <8094643+M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.blink-cmp-words: add m3l6h as maintainer
Date: Tue, 19 Aug 2025 18:43:44 +0000
Message-ID: <435065.patch.97c860635531@nixpkgs.nixlore.dev>
In-Reply-To: <435065@nixpkgs.nixlore.dev>
References: <435065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435065/commits/97c8606355313a4d6d1edc0cd3c57ce9ef48d332
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fa0b11598cfd..001f8138a7ac 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -335,6 +335,10 @@ in
 
   blink-cmp-words = super.blink-cmp-words.overrideAttrs {
     dependencies = [ self.blink-cmp ];
+    meta = {
+      description = "Offline word and synonym completion provider for Neovim";
+      maintainers = with lib.maintainers; [ m3l6h ];
+    };
   };
 
   bluloco-nvim = super.bluloco-nvim.overrideAttrs {
