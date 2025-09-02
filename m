From: "RustyNova" <rusty.nova.jsb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alistral: 0.5.13 -> 0.5.14
Date: Tue, 02 Sep 2025 08:54:27 +0000
Message-ID: <439468.patch.c58cacb5368f@nixpkgs.nixlore.dev>
In-Reply-To: <439468@nixpkgs.nixlore.dev>
References: <439468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439468/commits/c58cacb5368f46ada3630d451f2c1b69725e6ac1
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RustyNova016/Alistral/compare/v0.5.13...v0.5.14

Changelog: https://github.com/RustyNova016/Alistral/blob/v0.5.14/CHANGELOG.md
---
 pkgs/by-name/al/alistral/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alistral/package.nix b/pkgs/by-name/al/alistral/package.nix
index 294b0fdcdd24..30f1aa77e88b 100644
--- a/pkgs/by-name/al/alistral/package.nix
+++ b/pkgs/by-name/al/alistral/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alistral";
-  version = "0.5.13";
+  version = "0.5.14";
 
   src = fetchFromGitHub {
     owner = "RustyNova016";
     repo = "Alistral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z9YuoppOYghsiYhoa6nfbP+VMrdN5oY55+pS6p2pBX0=";
+    hash = "sha256-PffZx2rkOdwwhZ4LYE6ZiAWa68oZT3Gly6Is9gRPWdw=";
   };
 
-  cargoHash = "sha256-TyxeuDMmoRvIVaapA/KstFnARPpPv9h19Bg3/XnwQWs=";
+  cargoHash = "sha256-FfTySXynezMs/Nkuai+jZCSJnIo5D3obh3LboYYGhVk=";
 
   buildNoDefaultFeatures = true;
   # Would be cleaner with an "--all-features" option
