From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-mgba: 0-unstable-2026-06-19 -> 0-unstable-2026-08-09
Date: Sun, 28 Jun 2026 04:17:30 +0000
Message-ID: <536194.patch.f905541e5a29@nixpkgs.nixlore.dev>
In-Reply-To: <536194@nixpkgs.nixlore.dev>
References: <536194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536194/commits/f905541e5a29972e9f966449e046bc784ffd20ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-mgba/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mgba/package.nix b/pkgs/by-name/hi/highscore-mgba/package.nix
index f349d043bdff..08ae23a00eef 100644
--- a/pkgs/by-name/hi/highscore-mgba/package.nix
+++ b/pkgs/by-name/hi/highscore-mgba/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "highscore-mgba";
-  version = "0-unstable-2026-06-19";
+  version = "0-unstable-2026-08-09";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mgba";
-    rev = "cd3561415f98421e3369c47d6da1baca2bc85f75";
-    hash = "sha256-Ek76XTB5y/COiiOCz4v11+TqMus2qrngoVsdya6lJ6k=";
+    rev = "0396ed577617e9a99a5de17e77c904b6d810fc84";
+    hash = "sha256-mJA1T8LR6CbQjv/g4HTJ5Eh4hMhGnYJMTzLu7DIZw5k=";
   };
 
   outputs = [
