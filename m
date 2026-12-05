From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-expand: 1.0.128 -> 1.0.129
Date: Sat, 05 Dec 2026 17:40:06 +0000
Message-ID: <598039.patch.8497c70bf3c8@nixpkgs.nixlore.dev>
In-Reply-To: <598039@nixpkgs.nixlore.dev>
References: <598039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598039/commits/8497c70bf3c8f513b0595df3be152dfc5cdbc17f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-expand/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-expand/package.nix b/pkgs/by-name/ca/cargo-expand/package.nix
index ca2cb8b1e0ea..912d1db1770c 100644
--- a/pkgs/by-name/ca/cargo-expand/package.nix
+++ b/pkgs/by-name/ca/cargo-expand/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-expand";
-  version = "1.0.128";
+  version = "1.0.129";
 
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = "cargo-expand";
     tag = finalAttrs.version;
-    hash = "sha256-5GeUJCr6iqFnI/rDKQBiQ4VpWNJpMOb22g8Iy1wwec4=";
+    hash = "sha256-zbafhZYAx41Sr5tGnbsNlMG2sI9xYXgZoQoC+sqf4KE=";
   };
 
-  cargoHash = "sha256-es+hJCPQV8wbeNoSId7UszAyCJx0AXLN81OpTFGOAS8=";
+  cargoHash = "sha256-SOmmhL2aEpwXh+Sn1M/YfPR7bLpnjC/8m3Jv+tMrU+A=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
