From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydra: 0-unstable-2026-11-24 -> 0-unstable-2026-12-03
Date: Thu, 03 Dec 2026 21:40:28 +0000
Message-ID: <597219.patch.88778343e38f@nixpkgs.nixlore.dev>
In-Reply-To: <597219@nixpkgs.nixlore.dev>
References: <597219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597219/commits/88778343e38f6453a26cfa2c1c3e47e2d6befa2b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/e181b587af32365897c215c443b0389657bfdc23...df3b84be3b1fad4dc88c12b7bec7a182f66d85c5
(cherry picked from commit 83e6b2a8716e908f6e0f8aa2acf78bcf402c21a2)
---
 pkgs/by-name/hy/hydra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 71324c7c64dc..d35994e537f7 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -26,13 +26,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-11-24";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "e181b587af32365897c215c443b0389657bfdc23";
-    hash = "sha256-KlxcjZs0EKhvAggPeTtr2vMj4hQUaTzdJCbL1HR+f6c=";
+    rev = "df3b84be3b1fad4dc88c12b7bec7a182f66d85c5";
+    hash = "sha256-2FsMcDzez/GxDLkmWVvynWxlTntfLUavG2OUD8/rf1Y=";
   };
 
   # Which programs each of Hydra's programs runs, as `HYDRA_PROGRAM_<NAME>` variables.
