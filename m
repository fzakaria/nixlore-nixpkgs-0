From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-odoc: set excludeBrokenTreeSitterJson
Date: Sat, 10 Oct 2026 22:22:04 +0000
Message-ID: <572626.patch.e1f1a4216189@nixpkgs.nixlore.dev>
In-Reply-To: <572626@nixpkgs.nixlore.dev>
References: <572626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572626/commits/e1f1a4216189e008bd45ee8f6c3330f2dee933a5
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.6
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9685f7d11d3d..6cff2008cada 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2099,6 +2099,7 @@
         leungbk
       ];
     };
+    excludeBrokenTreeSitterJson = true;
   };
 
   ohm = {
