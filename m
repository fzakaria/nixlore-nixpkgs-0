From: "@zimeg" <zim@o526.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-jsonc: init
Date: Sat, 10 Jan 2026 20:47:38 +0000
Message-ID: <478810.patch.0c26231d248c@nixpkgs.nixlore.dev>
In-Reply-To: <478810@nixpkgs.nixlore.dev>
References: <478810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478810/commits/0c26231d248ca764703acfe90dc72384028247b5
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../parsing/tree-sitter/grammars/grammar-sources.nix     | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index e43fb4b8ccb5..a83e910c6a9b 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -497,6 +497,15 @@
     };
   };
 
+  jsonc = {
+    version = "0.3.0";
+    url = "gitlab:WhyNotHugo/tree-sitter-jsonc";
+    hash = "sha256-iWc2ePRiQnZ0FEdMAaAwa3iYt/SY0bEjQrZyqE9EhlU=";
+    meta = {
+      license = lib.licenses.mit;
+    };
+  };
+
   jsonnet = {
     version = "0-unstable-2024-08-15";
     url = "github:sourcegraph/tree-sitter-jsonnet/ddd075f1939aed8147b7aa67f042eda3fce22790";
