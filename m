From: "Rowenna Emma" <git@rowenna.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: describe as a language server
Date: Fri, 28 Nov 2025 17:22:44 +0000
Message-ID: <465998.patch.4b327144f5f9@nixpkgs.nixlore.dev>
In-Reply-To: <465998@nixpkgs.nixlore.dev>
References: <465998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465998/commits/4b327144f5f90791cfcd52b66ae7391e37c00771
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46f4c6ad1a873a624a94a99f4137b4688ae4f915)
---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index c73792ab8c99..afa7463a77cb 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   meta = with lib; {
-    description = "Modular compiler frontend for the Rust language";
+    description = "Language server for the Rust language";
     homepage = "https://rust-analyzer.github.io";
     license = with licenses; [
       mit
