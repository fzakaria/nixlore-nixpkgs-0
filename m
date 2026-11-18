From: "frangio" <fg@frang.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1ddc: 1.2.0 -> 1.3.1
Date: Wed, 18 Nov 2026 15:28:53 +0000
Message-ID: <589958.patch.2781b27241a6@nixpkgs.nixlore.dev>
In-Reply-To: <589958@nixpkgs.nixlore.dev>
References: <589958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589958/commits/2781b27241a6744ec5332202f2ef435b6ad35ce7
X-GitHub-Login: frangio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1ddc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
index f9f39a68b660..3f7b1e581602 100644
--- a/pkgs/by-name/m1/m1ddc/package.nix
+++ b/pkgs/by-name/m1/m1ddc/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "m1ddc";
-  version = "1.2.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "waydabber";
     repo = "m1ddc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-obs2qQvSkIDsWhCXJOF1Geiqqy19KDf0InyxRVod4hk=";
+    hash = "sha256-nBCtPHGM1nCQQkMqLg/zJZ4BaOxSsipxm8kCiElceSI=";
   };
 
   postPatch = ''
