From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-expand: 1.0.127 -> 1.0.128
Date: Sun, 29 Nov 2026 08:35:00 +0000
Message-ID: <594944.patch.c57beb31e2f7@nixpkgs.nixlore.dev>
In-Reply-To: <594944@nixpkgs.nixlore.dev>
References: <594944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594944/commits/c57beb31e2f77628f1355073459ad6b83c04e393
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dtolnay/cargo-expand/compare/1.0.127...1.0.128

Changelog: https://github.com/dtolnay/cargo-expand/releases/tag/1.0.128
---
 pkgs/by-name/ca/cargo-expand/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-expand/package.nix b/pkgs/by-name/ca/cargo-expand/package.nix
index 5b1198e7d853..ca2cb8b1e0ea 100644
--- a/pkgs/by-name/ca/cargo-expand/package.nix
+++ b/pkgs/by-name/ca/cargo-expand/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-expand";
-  version = "1.0.127";
+  version = "1.0.128";
 
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = "cargo-expand";
     tag = finalAttrs.version;
-    hash = "sha256-IRNIWIvNYVB93Q9yEg3QSBgI4o0pH6Lv3CWI70GjJJM=";
+    hash = "sha256-5GeUJCr6iqFnI/rDKQBiQ4VpWNJpMOb22g8Iy1wwec4=";
   };
 
-  cargoHash = "sha256-jFgbAtbMmNnyYE1qiNzWL3DKqSTB5fmd5/n2NmchavM=";
+  cargoHash = "sha256-es+hJCPQV8wbeNoSId7UszAyCJx0AXLN81OpTFGOAS8=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
