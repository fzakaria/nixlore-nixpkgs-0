From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lispPackages: shell.nix: update nixfmt reference
Date: Wed, 28 Jan 2026 02:08:06 +0000
Message-ID: <484607.patch.5f39d335286e@nixpkgs.nixlore.dev>
In-Reply-To: <484607@nixpkgs.nixlore.dev>
References: <484607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484607/commits/5f39d335286e4cbd20ec8e511ce59bac8d1b21ff
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/shell.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
index 811e8d3c1d28..4dd970c30821 100644
--- a/pkgs/development/lisp-modules/shell.nix
+++ b/pkgs/development/lisp-modules/shell.nix
@@ -1,10 +1,10 @@
 let
   pkgs = import ../../../. { };
-  inherit (pkgs) mkShellNoCC sbcl nixfmt-rfc-style;
+  inherit (pkgs) mkShellNoCC sbcl nixfmt;
 in
 mkShellNoCC {
   packages = [
-    nixfmt-rfc-style
+    nixfmt
     (sbcl.withPackages (
       ps:
       builtins.attrValues {
