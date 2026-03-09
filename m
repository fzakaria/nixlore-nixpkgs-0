From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-gitcommit: 0.4.0 -> 0.5.0
Date: Mon, 09 Mar 2026 19:32:59 +0000
Message-ID: <498324.patch.9579e1b4d3be@nixpkgs.nixlore.dev>
In-Reply-To: <498324@nixpkgs.nixlore.dev>
References: <498324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498324/commits/9579e1b4d3be9961fe2c0c6fdf037daebc727e64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..f773a605e48f 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -823,9 +823,9 @@
   };
 
   gitcommit = {
-    version = "0.4.0";
+    version = "0.5.0";
     url = "github:gbprod/tree-sitter-gitcommit";
-    hash = "sha256-KYfcs99p03b0RiPYnZeKJf677fmVf658FLZcFk2v2Ws=";
+    hash = "sha256-ttULjFU9slnPcT4bCjOozGkaKAOxMW5Oa2/caVNeEsA=";
     meta = {
       license = lib.licenses.wtfpl;
       maintainers = with lib.maintainers; [
