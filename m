From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: 1.31.1 -> 1.32.0
Date: Wed, 04 Nov 2026 00:29:10 +0000
Message-ID: <582925.patch.32990e4a8540@nixpkgs.nixlore.dev>
In-Reply-To: <582925@nixpkgs.nixlore.dev>
References: <582925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582925/commits/32990e4a8540e6d091b8090fb8a4984f2f8dcf21
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zizmorcore/zizmor/releases/tag/v1.32.0
Diff: https://github.com/zizmorcore/zizmor/compare/v1.31.1...v1.32.0
---
 pkgs/by-name/zi/zizmor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index c960887dd5a0..20a2ef7e0c67 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zizmor";
-  version = "1.31.1";
+  version = "1.32.0";
 
   src = fetchFromGitHub {
     owner = "zizmorcore";
     repo = "zizmor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eoFgGUBA4OjzW9ktCx25Ydg2ckIcBxLerEDRr4IFFfA=";
+    hash = "sha256-wBBMF6FNwzlJiVag5tE64YnDf5Se+J5kJ/beVfg9H/Q=";
   };
 
-  cargoHash = "sha256-i1tFtUUg7QOgepVjJH+KWtGh/Cw7oiSDQloh+eqc3yk=";
+  cargoHash = "sha256-b7tcTvECEFb1fBVSo6y+NL4YognKuOBjAVMIyrCXZGQ=";
 
   buildInputs = [
     rust-jemalloc-sys
