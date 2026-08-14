From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxygen: 1.17.0 -> 1.18.0
Date: Fri, 14 Aug 2026 00:36:27 +0000
Message-ID: <552481.patch.759ef14e615b@nixpkgs.nixlore.dev>
In-Reply-To: <552481@nixpkgs.nixlore.dev>
References: <552481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552481/commits/759ef14e615b0290edff87cb4f0c04c7d9db3734
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index 9ab45d795aa9..555602074601 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doxygen";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "doxygen";
     repo = "doxygen";
     tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-SSq/sFB9y2CFMeL58vgcHa2ulo+tPPUGT347ABoHoD4=";
+    hash = "sha256-HWQqBAmZG3WzWoUqfHnWDhL5OwHcF+Xcmuo8pHkPT38=";
   };
 
   # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
