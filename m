From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: use composite license
Date: Fri, 13 Nov 2026 09:43:23 +0000
Message-ID: <587582.patch.f3fe1d4995d4@nixpkgs.nixlore.dev>
In-Reply-To: <587582@nixpkgs.nixlore.dev>
References: <587582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587582/commits/f3fe1d4995d4fd6e155584723104493ca19814a4
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index 0c3d4e14d332..2326b99ff86b 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -76,10 +76,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Language server for the Rust language";
     homepage = "https://rust-analyzer.github.io";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = with lib.maintainers; [
       diogotcorreia
       oxalica
