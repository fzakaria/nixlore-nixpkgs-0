From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/47] tree-sitter-grammars.tree-sitter-chuck: init at 0-unstable-2026-03-27
Date: Sat, 11 Jul 2026 08:50:17 +0000
Message-ID: <540679.patch.eee35083a46f@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679/commits/eee35083a46f473b172d6a92e370703471f6cbb3
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 1bac41d52f29..2f8bafc80d38 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -272,6 +272,14 @@
     };
   };
 
+  chuck = {
+    version = "0-unstable-2026-03-27";
+    url = "github:tymbalodeon/tree-sitter-chuck";
+    rev = "68fb7bdba480915d87177feaa5593a666c0bb602";
+    hash = "sha256-yd+RWeY+gHtTkRaxYxXSv27yWupjZtnIDxbsUAMa9eg=";
+    meta.license = lib.licenses.mit;
+  };
+
   circom = {
     version = "0-unstable-2024-09-09";
     url = "github:Decurity/tree-sitter-circom";
