From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tree-sitter-sql: 0.3.8 -> 0.3.10
Date: Sat, 27 Sep 2025 11:26:34 +0000
Message-ID: <446622.patch.a5d7f30f8a95@nixpkgs.nixlore.dev>
In-Reply-To: <446622@nixpkgs.nixlore.dev>
References: <446622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446622/commits/a5d7f30f8a95b4b97d1d0c66bfd7755bb0d7ecb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tree-sitter-sql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
index d5df98fa4906..cbb332410241 100644
--- a/pkgs/development/python-modules/tree-sitter-sql/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-sql/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "tree-sitter-sql";
-  version = "0.3.8";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DerekStride";
     repo = "tree-sitter-sql";
     tag = "v${version}";
-    hash = "sha256-8gdbbz187sV8I+PJHubFyyQwGUqvo05Yw1DX7rOK4DI=";
+    hash = "sha256-vPPlDdLkenLG8uH26fzMOS3oxClCLSIKa6zhmDbnC/A=";
   };
 
   postUnpack = ''
