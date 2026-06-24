From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] tree-sitter-grammars.tree-sitter-nginx: 0-unstable-2024-10-15 -> 0-unstable-2026-01-02
Date: Wed, 24 Jun 2026 18:23:27 +0000
Message-ID: <535038.patch.68d16f98cb45@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/68d16f98cb45ed8d6f1bb999f7b8db8cb978539d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to active opa-oz fork on GitHub.

Closes #529789
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 2ea197dafca2..19e697445505 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1708,10 +1708,10 @@
   };
 
   nginx = {
-    version = "0-unstable-2024-10-15";
-    url = "gitlab:joncoole/tree-sitter-nginx";
-    rev = "f6d13cf6281b25f2ce342a49a41a10a0381e00f0";
-    hash = "sha256-ofFBxW4p7rZFZm9w5cyA0semYLJWFu9emv8bfTfAFok=";
+    version = "0-unstable-2026-01-02";
+    url = "github:opa-oz/tree-sitter-nginx";
+    rev = "47ade644d754cce57974aac44d2c9450e823d4f4";
+    hash = "sha256-exbjYJouZYcxC3suV7byqSEwu2r8hHj/wehPpf5Aecc=";
     meta = {
       license = lib.licenses.gpl3;
       maintainers = with lib.maintainers; [
