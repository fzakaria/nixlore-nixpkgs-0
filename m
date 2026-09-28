From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] diego: 0.23.0 -> 0.24.0
Date: Mon, 28 Sep 2026 06:09:40 +0000
Message-ID: <567749.patch.ab1f3157eefe@nixpkgs.nixlore.dev>
In-Reply-To: <567749@nixpkgs.nixlore.dev>
References: <567749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567749/commits/ab1f3157eefe8058ccfc641d421ab9f8a0c3983e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kent-tokyo/diego/compare/v0.23.0...v0.24.0

Changelog: https://github.com/kent-tokyo/diego/blob/refs/tags/v0.24.0/CHANGELOG.md
---
 pkgs/by-name/di/diego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diego/package.nix b/pkgs/by-name/di/diego/package.nix
index 3e61d1a0ce10..6913f572f366 100644
--- a/pkgs/by-name/di/diego/package.nix
+++ b/pkgs/by-name/di/diego/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diego";
-  version = "0.23.0";
+  version = "0.24.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kent-tokyo";
     repo = "diego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ufuDdnjM2Hnhpqu1D3/qXfr5Mjur3tdi+e14Yn88VCo=";
+    hash = "sha256-RnQezfJ+4d81Sl+b8PvEeRGRddniIHJZ1u/oqdA4okc=";
   };
 
-  cargoHash = "sha256-GXyQZaj1CGAJutOup36I39xYKMW7VWkMN5q7e2fPsWQ=";
+  cargoHash = "sha256-ODikAKNgZFthhMdPH5Os/SKFY3BGUhYjvVjSm/tx4/A=";
 
   passthru.updateScript = nix-update-script { };
 
