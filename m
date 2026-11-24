From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openblas: enable structuredAttrs
Date: Tue, 24 Nov 2026 14:47:07 +0000
Message-ID: <592606.patch.dc8581795f0a@nixpkgs.nixlore.dev>
In-Reply-To: <592606@nixpkgs.nixlore.dev>
References: <592606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592606/commits/dc8581795f0a9f1a260dc6f47fa9ce2dc8ea1ee5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 6ead13420802..d453855ce500 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -340,6 +340,8 @@ stdenv.mkDerivation (finalAttrs: {
     aarch64-multiplatform = pkgsCross.aarch64-multiplatform.openblas;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Basic Linear Algebra Subprograms";
     license = lib.licenses.bsd3;
