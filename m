From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-lsp-server: 0.4.7 -> 0.4.8
Date: Wed, 16 Jul 2025 01:04:54 +0000
Message-ID: <425642.patch.49bc95af4f20@nixpkgs.nixlore.dev>
In-Reply-To: <425642@nixpkgs.nixlore.dev>
References: <425642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425642/commits/49bc95af4f20d0b80bae849b43f9d819abb13124
X-GitHub-Login: r-ryantm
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
