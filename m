From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geonkick: 3.9.0 -> 3.9.1
Date: Mon, 07 Dec 2026 01:25:50 +0000
Message-ID: <598542.patch.9f39bd89975f@nixpkgs.nixlore.dev>
In-Reply-To: <598542@nixpkgs.nixlore.dev>
References: <598542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598542/commits/9f39bd89975f8addf01d1544c1f824bba9a4a696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geonkick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geonkick/package.nix b/pkgs/by-name/ge/geonkick/package.nix
index a7a154ca1891..0eddaf4e70d9 100644
--- a/pkgs/by-name/ge/geonkick/package.nix
+++ b/pkgs/by-name/ge/geonkick/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geonkick";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchFromGitLab {
     owner = "Geonkick-Synthesizer";
     repo = "geonkick";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ihTj17r1hIWBT5yyOHycXYefaYdDs8jN5rTF0iy88GE=";
+    hash = "sha256-hvkj2fUNqn2ZR0rt19pvd5H/HHh+9ZNfvbhjxGR1WNM=";
   };
 
   nativeBuildInputs = [
