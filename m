From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prek: Sort inputs
Date: Fri, 06 Mar 2026 07:47:43 +0000
Message-ID: <497124.patch.e66ba49ee123@nixpkgs.nixlore.dev>
In-Reply-To: <497124@nixpkgs.nixlore.dev>
References: <497124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497124/commits/e66ba49ee123a29e372b2dce2b1571422d7c0481
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index c6d60d4f7bc7..dff42f327cd6 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -1,14 +1,14 @@
 {
-  lib,
-  stdenv,
   fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
   git,
-  uv,
+  installShellFiles,
+  lib,
+  nix-update-script,
   python312,
+  rustPlatform,
+  stdenv,
+  uv,
   versionCheckHook,
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
