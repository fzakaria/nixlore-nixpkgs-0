From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-scfg: 0-unstable-2025-10-29 -> 1.0
Date: Fri, 28 Aug 2026 01:03:32 +0000
Message-ID: <557214.patch.3080489fc9f9@nixpkgs.nixlore.dev>
In-Reply-To: <557214@nixpkgs.nixlore.dev>
References: <557214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557214/commits/3080489fc9f98352a7c5ba80bf28bc700e2dec0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is tagged now so let's make use of that
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9872efd70681..0c5b18a7ea4b 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2721,10 +2721,9 @@
     };
   };
 
-  scfg = {
-    version = "0-unstable-2025-10-29";
-    url = "github:rockorager/tree-sitter-scfg";
-    rev = "d850fd470445d73de318a21d734d1e09e29b773c";
+  scfg = rec {
+    version = "1.0";
+    url = "github:rockorager/tree-sitter-scfg?ref=${version}";
     hash = "sha256-AnyOcQFA3N6AFZiG7eLS1xCm1qX6hko9lFV4oV9p/E8=";
     meta.license = lib.licenses.mit;
   };
