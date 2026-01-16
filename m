From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-mgba: 0-unstable-2026-01-02 -> 0-unstable-2026-01-16
Date: Fri, 16 Jan 2026 19:12:54 +0000
Message-ID: <480788.patch.0f2cfb26dc57@nixpkgs.nixlore.dev>
In-Reply-To: <480788@nixpkgs.nixlore.dev>
References: <480788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480788/commits/0f2cfb26dc57fb29d24aa087de4960c49e320720
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-mgba/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mgba/package.nix b/pkgs/by-name/hi/highscore-mgba/package.nix
index d573f8aeb19a..054b89c63b97 100644
--- a/pkgs/by-name/hi/highscore-mgba/package.nix
+++ b/pkgs/by-name/hi/highscore-mgba/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "highscore-mgba";
-  version = "0-unstable-2026-01-02";
+  version = "0-unstable-2026-01-16";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mgba";
-    rev = "a6d684ff03b91d219b861b85791f4069df698562";
-    hash = "sha256-Ur7BG+AJ6KQ+XX2qKoj13w556VNnHtxULXd1d+gHUig=";
+    rev = "d8e2d2d329417e6387563a495491e90dfa44426c";
+    hash = "sha256-aH167+XOboz6Q7rabYCfOf+qFm5ylzVTy4g38yx4Zj4=";
   };
 
   outputs = [
