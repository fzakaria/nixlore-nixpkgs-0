From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsynth: 1.0.5 -> 1.0.6
Date: Tue, 02 Jun 2026 00:38:25 +0000
Message-ID: <526942.patch.4c3588753890@nixpkgs.nixlore.dev>
In-Reply-To: <526942@nixpkgs.nixlore.dev>
References: <526942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526942/commits/4c358875389046e7b567a082ae3c53be7a7db8e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsynth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qs/qsynth/package.nix b/pkgs/by-name/qs/qsynth/package.nix
index 9df03820e21d..2a9a2e8daa6c 100644
--- a/pkgs/by-name/qs/qsynth/package.nix
+++ b/pkgs/by-name/qs/qsynth/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qsynth";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/qsynth/qsynth-${finalAttrs.version}.tar.gz";
-    hash = "sha256-s1z3gjKZKmsPYFrB6TFHijMUeL9xovSudQ1xphJK3Ng=";
+    hash = "sha256-e7oVka7CrrVxcao3aX0z8DjefuIrP4z1CqradyyomsE=";
   };
 
   nativeBuildInputs = [
