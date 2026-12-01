From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-11-20 -> 3.7.0-unstable-2026-11-24
Date: Tue, 01 Dec 2026 05:00:07 +0000
Message-ID: <595944.patch.c801f97ac7e4@nixpkgs.nixlore.dev>
In-Reply-To: <595944@nixpkgs.nixlore.dev>
References: <595944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595944/commits/c801f97ac7e49fd9b13e544e63f6f8d10ad8ecc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 3d2f2a5d0c5d..b0e3fdeb2210 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-11-20";
+  version = "3.7.0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "d7bc379832dd084a2d496e3f23238263eb830464";
-    hash = "sha256-JotwwgGdawapnitoNDL+bMM2cpXyjOpoWs4CdPbRSHo=";
+    rev = "c071413dadbc2855991b01ec1670b4f7f97d19df";
+    hash = "sha256-XjbNSv3YANIbRoVUDEmykL0PGZdtWsEtvf34Z0nkXfo=";
   };
 
   patches = [
