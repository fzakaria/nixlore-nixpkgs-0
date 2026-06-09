From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-nginx: 0-unstable-2024-10-15 -> 0-unstable-2026-06-03
Date: Tue, 09 Jun 2026 07:03:18 +0000
Message-ID: <529789.patch.b209fa748f6b@nixpkgs.nixlore.dev>
In-Reply-To: <529789@nixpkgs.nixlore.dev>
References: <529789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529789/commits/b209fa748f6b9c0edb4477a3551f3af2cdbf8777
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index a06f347fa0f0..8d02453f063c 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1696,10 +1696,10 @@
   };
 
   nginx = {
-    version = "0-unstable-2024-10-15";
+    version = "0-unstable-2026-06-03";
     url = "gitlab:joncoole/tree-sitter-nginx";
-    rev = "f6d13cf6281b25f2ce342a49a41a10a0381e00f0";
-    hash = "sha256-ofFBxW4p7rZFZm9w5cyA0semYLJWFu9emv8bfTfAFok=";
+    rev = "9413233132d1787aa8d7e8f295ee20b55ba991de";
+    hash = "sha256-VqVMIy+xdt1EnnqP1G2nMgCg6DLgtGRLj4d/b8IakIk=";
     meta = {
       license = lib.licenses.gpl3;
       maintainers = with lib.maintainers; [
