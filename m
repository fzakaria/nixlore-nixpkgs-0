From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entr: 5.8 -> 5.9
Date: Fri, 02 Oct 2026 12:57:16 +0000
Message-ID: <569439.patch.04b51535b83f@nixpkgs.nixlore.dev>
In-Reply-To: <569439@nixpkgs.nixlore.dev>
References: <569439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569439/commits/04b51535b83ff0e69642b0030b4a5246ba36629f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/entr/package.nix b/pkgs/by-name/en/entr/package.nix
index cb687415995e..a0f85fd6b963 100644
--- a/pkgs/by-name/en/entr/package.nix
+++ b/pkgs/by-name/en/entr/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "entr";
-  version = "5.8";
+  version = "5.9";
 
   src = fetchurl {
     url = "https://eradman.com/entrproject/code/entr-${finalAttrs.version}.tar.gz";
-    hash = "sha256-3Jor3FVrK+kAwdjN9DLeJkkt5a8/+t4ADUv9l/MSK/s=";
+    hash = "sha256-DvLOfbcoFnhEqRkElEzQfHzMb9MEG4ScrYYSJNEGqEU=";
   };
 
   postPatch = ''
