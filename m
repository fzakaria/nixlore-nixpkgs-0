From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: 0.0.12 -> 0.13.1
Date: Sun, 25 Oct 2026 23:24:35 +0000
Message-ID: <579015.patch.ceb3f578ab12@nixpkgs.nixlore.dev>
In-Reply-To: <579015@nixpkgs.nixlore.dev>
References: <579015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579015/commits/ceb3f578ab1265e0262242adcbd63a07e886030b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ulyssa/iamb/compare/v0.0.12...v0.13.1

Changelog: https://github.com/ulyssa/iamb/releases/tag/v0.13.1
---
 pkgs/by-name/ia/iamb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index 121e849ea480..ff3697e1f7c1 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iamb";
-  version = "0.0.12";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ulyssa";
     repo = "iamb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-66DN5tIqR5ppTVDqo3xoG3gl6rZrnikLsls/hqXAhb8=";
+    hash = "sha256-Bu/BDaf9KPoevx/yTQktWUF36REGVyJamuPdrXdMZ/A=";
   };
 
-  cargoHash = "sha256-gtkloBKCFdKskKmHw0YWX/x13I/ZyUHycm/7ZrRQCBI=";
+  cargoHash = "sha256-GZQk7bw8VFq6gEiJ2sLgbkvTACKxZlNbkI54cHt5dVc=";
 
   nativeBuildInputs = [
     installShellFiles
