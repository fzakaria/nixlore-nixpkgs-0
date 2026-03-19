From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tree-sitter-grammars.tree-sitter-just: update upstream
Date: Thu, 19 Mar 2026 16:42:22 +0000
Message-ID: <501353.patch.6a1aea7bb36a@nixpkgs.nixlore.dev>
In-Reply-To: <501353@nixpkgs.nixlore.dev>
References: <501353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501353/commits/6a1aea7bb36a8fa2f02dd41ae2c8ec4b9222a99b
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The just tree-sitter grammar was adopted by the just maintainer.
---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 53893a699a71..beab73cbbbeb 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1330,7 +1330,7 @@
 
   just = {
     version = "0-unstable-2025-01-05";
-    url = "github:IndianBoy42/tree-sitter-just";
+    url = "github:casey/tree-sitter-just";
     rev = "bb0c898a80644de438e6efe5d88d30bf092935cd";
     hash = "sha256-FwEuH/2R745jsuFaVGNeUTv65xW+MPjbcakRNcAWfZU=";
     meta = {
