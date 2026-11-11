From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-odoc: 0.2.0 -> 0.2.1
Date: Wed, 11 Nov 2026 10:34:10 +0000
Message-ID: <586671.patch.bbcaef77451b@nixpkgs.nixlore.dev>
In-Reply-To: <586671@nixpkgs.nixlore.dev>
References: <586671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586671/commits/bbcaef77451b89c5e4165dc4f44c24684968e964
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 65637ba5551f..245d4ab63dff 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2090,9 +2090,9 @@
   };
 
   odoc = rec {
-    version = "0.2.0";
+    version = "0.2.1";
     url = "github:tmcgilchrist/tree-sitter-odoc?ref=${version}";
-    hash = "sha256-hLx5spgka2fW7L2yjdDvNxRcEwcZsGGQ9Xd5bFITg8A=";
+    hash = "sha256-wUCXPzr00HuQdT4YEHZaTewqQo5IrL0+fCq3/tjjlkw=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
