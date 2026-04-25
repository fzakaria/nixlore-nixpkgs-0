From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.4.16 -> 2026.4.23
Date: Sat, 25 Apr 2026 21:26:35 +0000
Message-ID: <513479.patch.e197420d7e37@nixpkgs.nixlore.dev>
In-Reply-To: <513479@nixpkgs.nixlore.dev>
References: <513479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513479/commits/e197420d7e3760a0e23226d2a07a96e41a5e9c42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 1a9eeb4a3a40..9d7c8cac107b 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2496,9 +2496,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.4.16";
+    version = "2026.4.23";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-bWZsxfLr8e2Kv96EGOwTyycLBH8DhXsLrzUIABN5um8=";
+    hash = "sha256-2tAoK0X52cA+BkBus3aW3rlu+q3himH0WpgmU07aCcM=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [
