From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todo-txt-cli: 2.13.0 -> 2.15.0
Date: Wed, 02 Sep 2026 00:46:33 +0000
Message-ID: <558956.patch.3949812f8b36@nixpkgs.nixlore.dev>
In-Reply-To: <558956@nixpkgs.nixlore.dev>
References: <558956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558956/commits/3949812f8b36f210632f510c60ff31317055205e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todo-txt-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todo-txt-cli/package.nix b/pkgs/by-name/to/todo-txt-cli/package.nix
index 6f97d015d235..94f32073f3de 100644
--- a/pkgs/by-name/to/todo-txt-cli/package.nix
+++ b/pkgs/by-name/to/todo-txt-cli/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 let
-  version = "2.13.0";
+  version = "2.15.0";
 in
 stdenv.mkDerivation {
   pname = "todo.txt-cli";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/todotxt/todo.txt-cli/releases/download/v${version}/todo.txt_cli-${version}.tar.gz";
-    sha256 = "sha256-07klQ0ApqsISITwQP7ZXOk+WDHTdRno++sm9mv6J0V8=";
+    sha256 = "sha256-97XajlxDz8IX79Yrh0p6sqS02dt8NWehvbVMgHIB7OI=";
   };
 
   installPhase = ''
