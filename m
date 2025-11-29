From: "Hendrik Wolff" <hendrik.wolff@agdsn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shikane: Install all man pages in ./build/man/
Date: Sat, 29 Nov 2025 00:12:53 +0000
Message-ID: <466108.patch.569ca5d77906@nixpkgs.nixlore.dev>
In-Reply-To: <466108@nixpkgs.nixlore.dev>
References: <466108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466108/commits/569ca5d7790697ca7c15387ee322f531893a7bb6
X-GitHub-Login: hw0lff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
