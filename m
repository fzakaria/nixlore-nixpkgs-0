From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter.grammars.tree-sitter-nix-numtide: init at 0.5.0-unstable-2026-10-08
Date: Sun, 22 Nov 2026 17:11:08 +0000
Message-ID: <591784.patch.69d366d2550f@nixpkgs.nixlore.dev>
In-Reply-To: <591784@nixpkgs.nixlore.dev>
References: <591784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591784/commits/69d366d2550f6f7891d0956a4f16f9fa59e6f4dd
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 526026eaf0c9..c84cd2614744 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2013,6 +2013,16 @@
     };
   };
 
+  nix-numtide = {
+    version = "0.5.0-unstable-2026-10-08";
+    url = "github:numtide/tree-sitter-nix";
+    rev = "381ec8d119d9d24fd345174e2dc7b2e90f5d2b05";
+    hash = "sha256-EwFDD2WRGoyDyMW3lUBAsnt1aWjcQaDqfQ8rdceb7h8=";
+    meta = {
+      license = lib.licenses.mit;
+    };
+  };
+
   norg = {
     version = "0.2.6";
     url = "github:nvim-neorg/tree-sitter-norg";
