From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cel-go: 0.33.0 -> 0.33.4
Date: Mon, 07 Dec 2026 11:32:39 +0000
Message-ID: <598723.patch.fd8c1a2d721a@nixpkgs.nixlore.dev>
In-Reply-To: <598723@nixpkgs.nixlore.dev>
References: <598723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598723/commits/fd8c1a2d721a1d74260b9eb32dd410b954a30451
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72ebfbbcaa8aa60d73b5496f0300f725ab8c437f)
---
 pkgs/by-name/ce/cel-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cel-go/package.nix b/pkgs/by-name/ce/cel-go/package.nix
index 192412ec8995..ffe0bab84faf 100644
--- a/pkgs/by-name/ce/cel-go/package.nix
+++ b/pkgs/by-name/ce/cel-go/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "cel-go";
-  version = "0.33.0";
+  version = "0.33.4";
 
   src = fetchFromGitHub {
     owner = "cel-expr";
     repo = "cel-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yjWQCo7vyujW03Y6c5DKyLCLGJHaxBoMX/MEkv3eEcM=";
+    hash = "sha256-dbUBqU3HXkPD/rTKheaaDc9vWqZsYJvuQwvAcraTBzg=";
   };
 
   modRoot = "repl";
 
-  vendorHash = "sha256-7oI9hMcN1MixjjyvR06AUk3RBVc9jpOHYw8C30GXsSw=";
+  vendorHash = "sha256-V0gXuZMjGZfk0ef7vZSjRxfgoNaXjWZzMktBk8+84+Q=";
 
   subPackages = [
     "main"
