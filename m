From: "Danylo Kondratiev" <danylo@posteo.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-lsp-server: 0.4.7 -> 0.4.8
Date: Wed, 16 Jul 2025 17:52:34 +0000
Message-ID: <425857.patch.c62b47b8c8bf@nixpkgs.nixlore.dev>
In-Reply-To: <425857@nixpkgs.nixlore.dev>
References: <425857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425857/commits/c62b47b8c8bf7cb5b5986c0caa1d0ee2deeff857
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-lsp-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-lsp-server/package.nix b/pkgs/by-name/gu/guile-lsp-server/package.nix
index 31484912af86..ca4df00a636f 100644
--- a/pkgs/by-name/gu/guile-lsp-server/package.nix
+++ b/pkgs/by-name/gu/guile-lsp-server/package.nix
@@ -10,14 +10,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-lsp-server";
-  version = "0.4.7";
+  version = "0.4.8";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "rgherdt";
     repo = "scheme-lsp-server";
     tag = finalAttrs.version;
-    hash = "sha256-XNzon1l6CnCd4RasNrHHxWEBNhyaHXgdNLsvjvRLbfk=";
+    hash = "sha256-x0BqN2JM1eVmaHp+F4N8OsotqL8hlWNIE2rmCq9Qn+w=";
   };
 
   strictDeps = true;
