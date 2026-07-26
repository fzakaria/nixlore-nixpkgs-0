From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z3: 4.16.0 -> 5.0.0
Date: Sun, 26 Jul 2026 09:54:51 +0000
Message-ID: <545892.patch.80624bb6478e@nixpkgs.nixlore.dev>
In-Reply-To: <545892@nixpkgs.nixlore.dev>
References: <545892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545892/commits/80624bb6478e0c8b84b3ef1618a912832308e93e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 1a943e5d0a04..99ca642c3ea1 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -29,13 +29,13 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z3";
-  version = "4.16.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "Z3Prover";
     repo = "z3";
     rev = "z3-${finalAttrs.version}";
-    hash = "sha256-DnhX3kxggnFmyYwXEPBsBA1rh4oor1oIJR5TMJk/jvc=";
+    hash = "sha256-qB6XXho4LqItMuhUaDmapM0pQok8/ge1Lc4XM1crX04=";
   };
 
   patches = lib.optionals useCmakeBuild [
