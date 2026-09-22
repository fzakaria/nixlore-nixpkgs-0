From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mise: 2026.9.16 -> 2026.9.17
Date: Tue, 22 Sep 2026 18:11:26 +0000
Message-ID: <565961.patch.cfcecc7fe2db@nixpkgs.nixlore.dev>
In-Reply-To: <565961@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961/commits/cfcecc7fe2dbd0b07a52378c258a4de435ccc3f8
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/mise/releases/tag/v2026.9.17

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index edaab6a0aad6..c49a72a70269 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.9.16";
+  version = "2026.9.17";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tc/3ty4yxiYTc7YiRALBc2+j4Bii5Mm48weGqMd8TAY=";
+    hash = "sha256-prwZbxO9fEuGXCj/+IIXVoxVmSJcER2RChGV/BAeuRU=";
   };
 
-  cargoHash = "sha256-/geEorOwjXui4cSra0mbqE3V4S8sqmU50TA4whi6VfE=";
+  cargoHash = "sha256-2v8FcAL7LV39yPO+W59Dzeir3yMw8ARX1aFRh9motRM=";
 
   nativeBuildInputs = [
     installShellFiles
