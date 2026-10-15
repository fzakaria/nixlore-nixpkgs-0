From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-10-02 -> 3.7.0-unstable-2026-10-12
Date: Thu, 15 Oct 2026 18:37:27 +0000
Message-ID: <574552.patch.c4a7a69f504d@nixpkgs.nixlore.dev>
In-Reply-To: <574552@nixpkgs.nixlore.dev>
References: <574552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574552/commits/c4a7a69f504d7563238707d7b25f05e0cde8a614
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 65bf35979868..3bc40365f60b 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-10-02";
+  version = "3.7.0-unstable-2026-10-12";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "f2a80b9f59dd396698b3b507a19a56bfb8791af2";
-    hash = "sha256-RD+XNTp1O8OfHk4utkPHs1AlsM7Vux1rtt7XzWfZ8K4=";
+    rev = "c20282782c1ff3d8809a0d42c4664f312eec136d";
+    hash = "sha256-k+OULHqb8GLH3QmlQpLfK08MOewExIzAKoS73J2o+60=";
   };
 
   patches = [
