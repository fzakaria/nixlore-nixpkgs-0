From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openblas: add changelog URL
Date: Mon, 19 Jan 2026 10:43:46 +0000
Message-ID: <481596.patch.11de2f37e0d5@nixpkgs.nixlore.dev>
In-Reply-To: <481596@nixpkgs.nixlore.dev>
References: <481596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481596/commits/11de2f37e0d5db6d61b48c3d646a34f59b985de4
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 7448dc7c661b..a643fb1386ec 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -344,6 +344,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Basic Linear Algebra Subprograms";
     license = lib.licenses.bsd3;
     homepage = "https://github.com/OpenMathLib/OpenBLAS";
+    changelog = "https://github.com/OpenMathLib/OpenBLAS/releases/tag/v${finalAttrs.version}";
     platforms = lib.attrNames configs;
     maintainers = with lib.maintainers; [ ttuegel ];
   };
