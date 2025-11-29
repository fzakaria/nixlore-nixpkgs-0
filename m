From: "Hendrik Wolff" <hendrik.wolff@agdsn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shikane: Install all man pages in ./build/man/
Date: Sat, 29 Nov 2025 10:49:14 +0000
Message-ID: <466221.patch.454ea1b74d54@nixpkgs.nixlore.dev>
In-Reply-To: <466221@nixpkgs.nixlore.dev>
References: <466221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466221/commits/454ea1b74d54b3004b2c7462ee08916d7a1733b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 569ca5d7790697ca7c15387ee322f531893a7bb6)
---
 pkgs/by-name/sh/shikane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shikane/package.nix b/pkgs/by-name/sh/shikane/package.nix
index 62bdc9cc4cd9..6fdb953d80f1 100644
--- a/pkgs/by-name/sh/shikane/package.nix
+++ b/pkgs/by-name/sh/shikane/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   postInstall = ''
-    installManPage ./build/man/shikane.*
+    installManPage ./build/man/*
   '';
 
   # upstream has no tests
