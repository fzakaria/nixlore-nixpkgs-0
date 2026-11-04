From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgfmt: 2.3.1 -> 2.3.2
Date: Wed, 04 Nov 2026 02:39:47 +0000
Message-ID: <582964.patch.30c68bbb0154@nixpkgs.nixlore.dev>
In-Reply-To: <582964@nixpkgs.nixlore.dev>
References: <582964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582964/commits/30c68bbb015452c90133c2f56ae20f51058e8c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgfmt/package.nix b/pkgs/by-name/pg/pgfmt/package.nix
index 5f25dfc33f51..ed474f138eb9 100644
--- a/pkgs/by-name/pg/pgfmt/package.nix
+++ b/pkgs/by-name/pg/pgfmt/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "pgfmt";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "gmr";
     repo = "pgfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JNlIrE+ppT6Vk/t0cy/7Nm+G4s6mHl32QeksR3Ec6CQ=";
+    hash = "sha256-DHSgmuqocrJoLsK1dU2jt2M4DiTupxAM42GvDx0VyI8=";
   };
 
-  cargoHash = "sha256-DQH54QOd0BS4uIYA70yV0BNEY3SHyc18qqKr1Jbebe8=";
+  cargoHash = "sha256-crpVd2xKBtKnFJhdzB3+t1qVXGDVjrf6adGZeAOQzPg=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
