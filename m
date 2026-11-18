From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-erlang: 0.21.0 -> 0.23.0
Date: Wed, 18 Nov 2026 14:10:44 +0000
Message-ID: <589929.patch.309177c581b6@nixpkgs.nixlore.dev>
In-Reply-To: <589929@nixpkgs.nixlore.dev>
References: <589929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589929/commits/309177c581b68a9160a1431cdce277c6e073fe24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..3338586e8102 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -725,9 +725,9 @@
   };
 
   erlang = rec {
-    version = "0.21.0";
+    version = "0.23.0";
     url = "github:WhatsApp/tree-sitter-erlang?ref=${version}";
-    hash = "sha256-K4ytlHKE5YW8gu1YvXVv9bKrpU6o0I7NNP0kXcV4mSk=";
+    hash = "sha256-FWug6xsj3qKy4LuyJdGQPCWFJ8DR2jyZc5cO4xKxJK4=";
     meta = {
       license = lib.licenses.asl20;
     };
