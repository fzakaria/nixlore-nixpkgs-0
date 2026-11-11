From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rs-lxmf: 1.3.0 -> 1.4.0
Date: Wed, 11 Nov 2026 21:01:37 +0000
Message-ID: <586906.patch.06a71582f377@nixpkgs.nixlore.dev>
In-Reply-To: <586906@nixpkgs.nixlore.dev>
References: <586906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586906/commits/06a71582f377b51f3fa7e4e8f0b38bc2dcbf54c5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ratspeak/rsLXMF/compare/v1.3.0...v1.4.0

Changelog: https://github.com/ratspeak/rsLXMF/releases/tag/v1.4.0
---
 pkgs/by-name/rs/rs-lxmf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rs-lxmf/package.nix b/pkgs/by-name/rs/rs-lxmf/package.nix
index f0fe4fd19479..f5c4096ea70c 100644
--- a/pkgs/by-name/rs/rs-lxmf/package.nix
+++ b/pkgs/by-name/rs/rs-lxmf/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rs-lxmf";
-  version = "1.3.0";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXMF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AVZoS97FQpB0iPLpIdab/Ao8mn+KGwQgiGlLsEOj/NY=";
+    hash = "sha256-j7CjS5UUj6nOCZT7yu7tv20u4JTjKcFxEQVg1MTTbeA=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
-  cargoHash = "sha256-PWTVcpFamD8Mak/2+G2+JMkEwU4ApCgRPlLQ1mt81nA=";
+  cargoHash = "sha256-aMTosMqTgtWuBU6NE5uqKKgIFRwqRQkdfOwvJW90aRY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
