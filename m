From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-gsl: 4.2.2 -> 5.0.1
Date: Wed, 26 Aug 2026 22:50:55 +0000
Message-ID: <556849.patch.7b6f0f83c2ce@nixpkgs.nixlore.dev>
In-Reply-To: <556849@nixpkgs.nixlore.dev>
References: <556849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556849/commits/7b6f0f83c2ce193ecbe880f1eaed882533d0aa48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-gsl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index 1f6a66c8ad19..02b9498bc383 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microsoft-gsl";
-  version = "4.2.2";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "GSL";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nWPjUPDx6Wp2BkREkZV+Nr9AUeUzpKlQ5c1CPp2Ks+M=";
+    hash = "sha256-XpaDcqmjuYFgHSYqpp3b8VwmN29LloftU/81NNdYefU=";
   };
 
   nativeBuildInputs = [
