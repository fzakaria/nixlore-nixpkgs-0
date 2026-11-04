From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-drools: 0.1.0 -> 0.2.0
Date: Wed, 04 Nov 2026 13:00:45 +0000
Message-ID: <583183.patch.deaf508f8b0b@nixpkgs.nixlore.dev>
In-Reply-To: <583183@nixpkgs.nixlore.dev>
References: <583183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583183/commits/deaf508f8b0bb3a39e3c898088cfe97621440e38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dc807f811ee0..78de7f556a9f 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -568,9 +568,9 @@
   };
 
   drools = {
-    version = "0.1.0";
+    version = "0.2.0";
     url = "github:iByteABit256/tree-sitter-drools";
-    hash = "sha256-TuIJbr5URQJOChsb0OuiLO3A0mUyoZ0zMU4dzquhL58=";
+    hash = "sha256-G1NKHkEKNoiDbHJjddp6MtdyR3oGfsRyv3MSym4DWrQ=";
     excludeBrokenTreeSitterJson = true;
     meta.license = lib.licenses.agpl3Only;
   };
