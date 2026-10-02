From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter-grammars.tree-sitter-rake: init at 0.7.0
Date: Fri, 02 Oct 2026 02:46:17 +0000
Message-ID: <569269.patch.cf31303abcdf@nixpkgs.nixlore.dev>
In-Reply-To: <569269@nixpkgs.nixlore.dev>
References: <569269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569269/commits/cf31303abcdf0b9eb0d59e2936447047593699d0
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
Assisted-by: Codex GPT-6.1 Sol
---
 .../tr/tree-sitter/grammars/grammar-sources.nix        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 2b626ef3801e..be005e5df1bc 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2531,6 +2531,16 @@
     };
   };
 
+  rake = {
+    version = "0.7.0";
+    url = "github:rakelang/tree-sitter-rake/v0.7.0";
+    hash = "sha256-PQyaIoEMzWZoSf6fvzSOZoltzpxDdCNUmMpWjmz7rho=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ kaistarkk ];
+    };
+  };
+
   razor = {
     version = "0-unstable-2026-04-20";
     url = "github:tris203/tree-sitter-razor";
