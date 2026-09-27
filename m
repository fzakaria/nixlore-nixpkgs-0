From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-lsp-server: 0.4.8 -> 0.4.10
Date: Sun, 27 Sep 2026 12:41:46 +0000
Message-ID: <567477.patch.3789d471797f@nixpkgs.nixlore.dev>
In-Reply-To: <567477@nixpkgs.nixlore.dev>
References: <567477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567477/commits/3789d471797f2c63213583c42a929981c58e8e10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-lsp-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-lsp-server/package.nix b/pkgs/by-name/gu/guile-lsp-server/package.nix
index 08d03d1654fe..bfcddd5a4880 100644
--- a/pkgs/by-name/gu/guile-lsp-server/package.nix
+++ b/pkgs/by-name/gu/guile-lsp-server/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-lsp-server";
-  version = "0.4.8";
+  version = "0.4.10";
 
   src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "scheme-lsp-server";
     tag = finalAttrs.version;
-    hash = "sha256-x0BqN2JM1eVmaHp+F4N8OsotqL8hlWNIE2rmCq9Qn+w=";
+    hash = "sha256-GBfl9oOY4N5CZaOgcoBE6tt3TikxBXAElonwDtFGi5g=";
   };
 
   strictDeps = true;
