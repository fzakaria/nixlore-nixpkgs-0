From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc_filesystem: 1.5.14 -> 1.5.16
Date: Tue, 28 Jul 2026 02:25:34 +0000
Message-ID: <546523.patch.cba72d0c972d@nixpkgs.nixlore.dev>
In-Reply-To: <546523@nixpkgs.nixlore.dev>
References: <546523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546523/commits/cba72d0c972d65a2d77342947648b467115f0b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghc_filesystem/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
index 503de44f004c..b4eca08dfddf 100644
--- a/pkgs/by-name/gh/ghc_filesystem/package.nix
+++ b/pkgs/by-name/gh/ghc_filesystem/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "filesystem";
-  version = "1.5.14";
+  version = "1.5.16";
 
   src = fetchFromGitHub {
     owner = "gulrak";
     repo = "filesystem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XZ0IxyNIAs2tegktOGQevkLPbWHam/AOFT+M6wAWPFg=";
+    hash = "sha256-9jGjdFgsu9zIebB2gjkPGI4UkCf627jKTHUzZvXXelQ=";
   };
 
   nativeBuildInputs = [ cmake ];
