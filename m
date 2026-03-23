From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harlequin: fix build
Date: Mon, 23 Mar 2026 05:53:46 +0000
Message-ID: <502418.patch.b719ea15be19@nixpkgs.nixlore.dev>
In-Reply-To: <502418@nixpkgs.nixlore.dev>
References: <502418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502418/commits/b719ea15be19e37aafed5b002ea7155182522232
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 21d8ab2bd7eb..a5ea97b1a59a 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -29,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "questionary"
     "rich-click"
     "textual"
+    "tomlkit"
     "tree-sitter"
     "tree-sitter-sql"
   ];
