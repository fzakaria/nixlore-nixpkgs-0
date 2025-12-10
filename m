From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zasm: 4.4.17 -> 4.5.0
Date: Wed, 10 Dec 2025 18:34:01 +0000
Message-ID: <469675.patch.7b29d88a195e@nixpkgs.nixlore.dev>
In-Reply-To: <469675@nixpkgs.nixlore.dev>
References: <469675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469675/commits/7b29d88a195ee8b6ae43a3b6218669940320fd13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zasm/package.nix b/pkgs/by-name/za/zasm/package.nix
index c813b9827edc..f46397a33b45 100644
--- a/pkgs/by-name/za/zasm/package.nix
+++ b/pkgs/by-name/za/zasm/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zasm";
-  version = "4.4.17";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "megatokio";
     repo = "zasm";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-nc8hlGfix9eVTP5ZimmLKv22cdfsKRfrG70brpUh6CA=";
+    hash = "sha256-bymcbuz3hcUYeqoYtY2mm7rDYPgPVHoaxKQ/LBWsskQ=";
     postFetch = ''
       # remove folder containing files with weird names (causes the hash to turn out differently under macOS vs. Linux)
       rm -rv $out/Test
