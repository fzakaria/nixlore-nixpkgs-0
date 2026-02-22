From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-fish: 3.6.0 -> 3.7.0
Date: Sun, 22 Feb 2026 12:54:45 +0000
Message-ID: <493020.patch.eaef97894cd8@nixpkgs.nixlore.dev>
In-Reply-To: <493020@nixpkgs.nixlore.dev>
References: <493020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493020/commits/eaef97894cd897b910ee18aae69b5d4bacdc8919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d034b612a02d..526ef37bb341 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -689,9 +689,9 @@
   };
 
   fish = rec {
-    version = "3.6.0";
+    version = "3.7.0";
     url = "github:ram02z/tree-sitter-fish?ref=${version}";
-    hash = "sha256-ZQj6XR7pHGoCOBS6GOHiRW9LWNoNPlwVcZe5F2mtGNE=";
+    hash = "sha256-n6eGMdbW1Rsn5XbszLSSSG3F8jh+loYnPEiabNY+jfk=";
     meta = {
       license = lib.licenses.unlicense;
     };
