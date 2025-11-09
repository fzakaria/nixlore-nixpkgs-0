From: "er0k" <er0k@er0k.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.7.5 -> 7.7.9
Date: Sun, 09 Nov 2025 19:53:38 +0000
Message-ID: <460137.patch.6ea3707c7cea@nixpkgs.nixlore.dev>
In-Reply-To: <460137@nixpkgs.nixlore.dev>
References: <460137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460137/commits/6ea3707c7cea6e434594786a10e070f0705cbd09
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ByteNess/aws-vault/compare/v7.7.5...v7.7.9
---
 pkgs/by-name/aw/aws-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index f571c25b9782..a0be81c12a4a 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -9,17 +9,17 @@
 }:
 buildGoModule rec {
   pname = "aws-vault";
-  version = "7.7.5";
+  version = "7.7.9";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${version}";
-    hash = "sha256-K91GNyvtjDO6UMU9cC+TbUdMWdXrPlKLU8u5cbEMdRA=";
+    hash = "sha256-+3hd3nSEm11GrxI0d7ie7q3aaXi/omkQrbClHUdi3Ws=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-3AL3vjKqzjrzgPrLLwIgWpn1hRB6soTMbaRly/fvziA=";
+  vendorHash = "sha256-300nYa+aatG1p0AxaopbAGyzzmlpNVZmY3JPcYnMKRo=";
 
   nativeBuildInputs = [
     installShellFiles
