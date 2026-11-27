From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimalloc: 3.5.3 -> 3.7.2
Date: Fri, 27 Nov 2026 07:22:12 +0000
Message-ID: <593996.patch.8c60437fc8db@nixpkgs.nixlore.dev>
In-Reply-To: <593996@nixpkgs.nixlore.dev>
References: <593996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593996/commits/8c60437fc8dba000f49fa0dff215e341b062a381
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimalloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 0414492d9967..c8f84e772f94 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mimalloc";
-  version = "3.5.3";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GmLMWdUR2/VXJY7A8dZtwoV9FJIx0sxj8KWI4kG8IrU=";
+    hash = "sha256-/R9tNeeCFZPK5MXVKDrimT9wNNa92vUHQM67EHBbOAE=";
   };
 
   doCheck = !stdenv.hostPlatform.isStatic;
