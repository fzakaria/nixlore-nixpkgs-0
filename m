From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-opam: init at 0-unstable-2026-04-05
Date: Mon, 06 Apr 2026 01:20:18 +0000
Message-ID: <507132.patch.b8e7248314f1@nixpkgs.nixlore.dev>
In-Reply-To: <507132@nixpkgs.nixlore.dev>
References: <507132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507132/commits/b8e7248314f1888ce7cfca8db9cc74e6527c3c47
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../parsing/tree-sitter/grammars/grammar-sources.nix   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 7360c7a66d6b..75a74bbf40f4 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1807,6 +1807,16 @@
     };
   };
 
+  opam = {
+    version = "0-unstable-2026-04-05";
+    url = "github:tmcgilchrist/tree-sitter-opam";
+    rev = "8869773f9cef795cc02da3b98cfafcaf9febc6b0";
+    hash = "sha256-q/BLM4d3H+dw93CbFLtynCJ1K4I4hJ9XBM4yaG2Z5Rk=";
+    meta = {
+      license = lib.licenses.mit;
+    };
+  };
+
   opencl = {
     version = "0-unstable-2023-03-30";
     url = "github:lefp/tree-sitter-opencl";
