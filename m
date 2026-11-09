From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: add oniguruma as buildInputs
Date: Mon, 09 Nov 2026 03:53:03 +0000
Message-ID: <585254.patch.d8ce61fbd5c7@nixpkgs.nixlore.dev>
In-Reply-To: <585254@nixpkgs.nixlore.dev>
References: <585254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585254/commits/d8ce61fbd5c7f4ecdc46263ca9a59cbd8aaba7af
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fresh-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index ca6ad235715b..49360e1e2823 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -8,6 +8,7 @@
   openssl,
   gitMinimal,
   python3,
+  oniguruma,
   nix-update-script,
   versionCheckHook,
 }:
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    oniguruma
   ];
 
   preBuild = ''
