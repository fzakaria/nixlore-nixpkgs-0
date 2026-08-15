From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-07-30 -> 3.7.0-unstable-2026-08-14
Date: Sat, 15 Aug 2026 02:34:25 +0000
Message-ID: <552850.patch.4ac0d9ed790d@nixpkgs.nixlore.dev>
In-Reply-To: <552850@nixpkgs.nixlore.dev>
References: <552850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552850/commits/4ac0d9ed790d6d0fab9aae78227d6cb407b7f7ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index f17d042e8198..96415f752da3 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-07-30";
+  version = "3.7.0-unstable-2026-08-14";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "e37e22e43119153192a573fe2d558b703311bb74";
-    hash = "sha256-NGy3MpttueujklFnV7bOlyqMPXHNAF5CqnJ+Hsbjt7k=";
+    rev = "1e7162d93eb088f5f3d6752528c728bc073d4098";
+    hash = "sha256-uFgZpkau2p78nR4K1MM6tGj/76u3ZrQ1dDHLoNeGKwQ=";
   };
 
   patches = [
