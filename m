From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] tree-sitter-grammars.tree-sitter-lua: 0.0.19-unstable-2025-05-16 -> 0.0.19-unstable-2026-02-26
Date: Wed, 24 Jun 2026 18:23:24 +0000
Message-ID: <535038.patch.0536fa91dd70@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/0536fa91dd705d7c2fef948f7b3eb55833a638df
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.

Closes #519040
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index b575114ed34e..a5ed50d20dfd 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1539,10 +1539,10 @@
   };
 
   lua = {
-    version = "0.0.19-unstable-2025-05-16";
-    url = "github:MunifTanjim/tree-sitter-lua";
-    rev = "4fbec840c34149b7d5fe10097c93a320ee4af053";
-    hash = "sha256-fO8XqlauYiPR0KaFzlAzvkrYXgEsiSzlB3xYzUpcbrs=";
+    version = "0.0.19-unstable-2026-02-26";
+    url = "github:tree-sitter-grammars/tree-sitter-lua";
+    rev = "10fe0054734eec83049514ea2e718b2a56acd0c9";
+    hash = "sha256-VzaaN5pj7jMAb/u1fyyH6XmLI+yJpsTlkwpLReTlFNY=";
     meta = {
       license = lib.licenses.mit;
     };
