From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sif: 0-unstable-2026-08-22 -> 0-unstable-2026-10-05
Date: Tue, 06 Oct 2026 17:25:10 +0000
Message-ID: <570949.patch.3596bdc1a6c4@nixpkgs.nixlore.dev>
In-Reply-To: <570949@nixpkgs.nixlore.dev>
References: <570949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570949/commits/3596bdc1a6c42b848c01acf017fcf187bef66837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index c29d1e245821..8b4ccddf0612 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sif";
-  version = "0-unstable-2026-08-22";
+  version = "0-unstable-2026-10-05";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    rev = "e9d578a7450b70e33b9ebf43ac0ef6c06fde062b";
-    hash = "sha256-TtFTgu3lJXIUfIH+BY6DHSm1CQcFmZ3tJuraYmh5el8=";
+    rev = "89665d77a95c7cadb67c9814b05af735ce4d7f4e";
+    hash = "sha256-4r9NXeexcTBSuN9xmpHjadzPBuCsUPvMJyjGMxQG3/I=";
   };
 
   vendorHash = "sha256-AS+nZSM0Fnv4vs08OMLCM8jZXeE9bH4Vj/V+sfpbqRE=";
