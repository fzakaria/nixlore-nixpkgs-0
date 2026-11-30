From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: 1.60.2 -> 1.61.1
Date: Mon, 30 Nov 2026 18:29:42 +0000
Message-ID: <595703.patch.d6c8433cd1c4@nixpkgs.nixlore.dev>
In-Reply-To: <595703@nixpkgs.nixlore.dev>
References: <595703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595703/commits/d6c8433cd1c444d2c9867059173e490a5eac1221
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 1de65717fb1a..b4e01a869342 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -33,16 +33,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.60.2";
+  version = "1.61.1";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXk9tnTp9vfL1/9BEJ7TYBZdemAnoc039pMzabRqxhU=";
+    hash = "sha256-Sxfq4fw/HiCCVWwomAeB9UW5wtYFGUFF1hp0x8cdKYY=";
   };
 
-  cargoHash = "sha256-vqKRl4qxlHDEqe652BPtfnWvsee/X0rwaFcuY9AoA7Q=";
+  cargoHash = "sha256-Ss6SBPMpQw3wnhHb8bbWm530UsbrGRAzLlKd3jAKMmg=";
 
   cargoBuildFlags = [
     "--bin"
