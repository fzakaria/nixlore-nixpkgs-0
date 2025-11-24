From: "Hendrik Wolff" <hendrik.wolff@agdsn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shikane: Fix man page output path
Date: Mon, 24 Nov 2025 10:44:31 +0000
Message-ID: <464529.patch.abe62dc1874f@nixpkgs.nixlore.dev>
In-Reply-To: <464529@nixpkgs.nixlore.dev>
References: <464529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464529/commits/abe62dc1874f4362ad5082554973bdaa38f81ebe
X-GitHub-Login: hw0lff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shikane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shikane/package.nix b/pkgs/by-name/sh/shikane/package.nix
index fce66f029f68..62bdc9cc4cd9 100644
--- a/pkgs/by-name/sh/shikane/package.nix
+++ b/pkgs/by-name/sh/shikane/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   postInstall = ''
-    installManPage ./build/shikane.*
+    installManPage ./build/man/shikane.*
   '';
 
   # upstream has no tests
