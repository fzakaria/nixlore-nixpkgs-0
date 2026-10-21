From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solvespace: 3.2 -> 3.3
Date: Wed, 21 Oct 2026 09:20:59 +0000
Message-ID: <576751.patch.cdfdf5ed987a@nixpkgs.nixlore.dev>
In-Reply-To: <576751@nixpkgs.nixlore.dev>
References: <576751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576751/commits/cdfdf5ed987a6e047175a16b594338ad3009c930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solvespace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index beb298c35957..fd75e433b3f3 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solvespace";
-  version = "3.2";
+  version = "3.3";
 
   __structuredAttrs = true;
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "solvespace";
     repo = "solvespace";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+ZSAC7wDOaN51RjbSAqaQOp10JzxSME3g0ln4VdkwcA=";
+    hash = "sha256-E9FVjzo+3ymmu1WyzsJSayxIt8x8QAryqHl7OmDrKGk=";
     fetchSubmodules = true;
   };
 
