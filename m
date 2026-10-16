From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zola: add missing system libs
Date: Fri, 16 Oct 2026 18:42:48 +0000
Message-ID: <574934.patch.77dda3b1aa3f@nixpkgs.nixlore.dev>
In-Reply-To: <574934@nixpkgs.nixlore.dev>
References: <574934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574934/commits/77dda3b1aa3f12a07b2b7e0ea28f8e3679d4d671
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zola/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
index dc74dd045a8f..b0d532c29013 100644
--- a/pkgs/by-name/zo/zola/package.nix
+++ b/pkgs/by-name/zo/zola/package.nix
@@ -5,7 +5,9 @@
   rustPlatform,
   cacert,
   pkg-config,
+  aws-lc,
   oniguruma,
+  zstd,
   installShellFiles,
   testers,
 }:
@@ -29,7 +31,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     oniguruma
+    zstd
   ];
 
   checkInputs = [
