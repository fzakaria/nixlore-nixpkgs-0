From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badness: 0.29.1 -> 0.30.0
Date: Tue, 24 Nov 2026 13:44:40 +0000
Message-ID: <592576.patch.e9fbbfe55dd1@nixpkgs.nixlore.dev>
In-Reply-To: <592576@nixpkgs.nixlore.dev>
References: <592576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592576/commits/e9fbbfe55dd13536ec9154b8889647faaceeef6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badness/package.nix b/pkgs/by-name/ba/badness/package.nix
index 19b30d044166..eadc4c6c22a8 100644
--- a/pkgs/by-name/ba/badness/package.nix
+++ b/pkgs/by-name/ba/badness/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "badness";
-  version = "0.29.1";
+  version = "0.30.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "badness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2+J7Uj8nlZab8Ha7BTmkMMkfKcZ+L+luO8U5fU5yfJ8=";
+    hash = "sha256-SglC9LsKUBx04D3OO33s095PH/u9b27gtZwGZDTG9RA=";
   };
 
-  cargoHash = "sha256-4ATtbz4dvyueL1wm2WK5ikdz0zZB32USmafc89uketY=";
+  cargoHash = "sha256-8N1q0sDCwZHOZEsP6m46h4HRYJs4OrQClARJwG4POqU=";
 
   nativeBuildInputs = [
     installShellFiles
