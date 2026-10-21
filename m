From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: 3.1.1 -> 3.1.2
Date: Wed, 21 Oct 2026 20:07:23 +0000
Message-ID: <576982.patch.2d1eebae1c2b@nixpkgs.nixlore.dev>
In-Reply-To: <576982@nixpkgs.nixlore.dev>
References: <576982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576982/commits/2d1eebae1c2b09d12c52ceb07a3f4df579f12f00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/01mf02/jaq/compare/v3.1.1...v3.1.2

Changelog: https://github.com/01mf02/jaq/releases/tag/v3.1.2
(cherry picked from commit 2c004c46c010724a0482f1a9f6fd227646fcb7b1)
---
 pkgs/by-name/ja/jaq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index d3dd148209ac..347764f8b3ac 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jaq";
-  version = "3.1.1";
+  version = "3.1.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "01mf02";
     repo = "jaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/yAwLcPwfW5UH+PCCrsFaM0Nuk1S5QONLsNgvVCBLX8=";
+    hash = "sha256-aUmJxZaILF2r/w2iXty9ZeRMqqIytQtJOnwPvTLeQFA=";
   };
 
-  cargoHash = "sha256-5+IBUOTO7XNWogQBNEt8XydLZ1xTvldvx5lIfh7K0QA=";
+  cargoHash = "sha256-zU7LNHoUK1H+BoK5KvOF59lyfc1Vy2TxbaaCiQ6/H9E=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
