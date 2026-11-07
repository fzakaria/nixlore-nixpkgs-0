From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-confetti: init at 0.1.0
Date: Sat, 07 Nov 2026 16:16:36 +0000
Message-ID: <584556.patch.a006f185a3af@nixpkgs.nixlore.dev>
In-Reply-To: <584556@nixpkgs.nixlore.dev>
References: <584556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584556/commits/a006f185a3af26cbeb154a73b73bd1d69c3bf857
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dc807f811ee0..6d340ce9eb60 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -353,6 +353,14 @@
     meta.license = lib.licenses.asl20;
   };
 
+  confetti = {
+    version = "0.1.0";
+    url = "github:unclechu/tree-sitter-confetti";
+    rev = "v0.1.0";
+    hash = "sha256-TIN1qJlk++FZgZJxxgEL2ZnfqBQHTzeSUVccaNiJgUQ=";
+    meta.license = lib.licenses.unlicense;
+  };
+
   cpon = {
     version = "0-unstable-2023-06-06";
     url = "github:fvacek/tree-sitter-cpon";
