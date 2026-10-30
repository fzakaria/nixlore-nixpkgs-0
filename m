From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blesh: 0.4.0-devel3-unstable-2026-09-08 -> 0.4.0-devel3-unstable-2026-10-27
Date: Fri, 30 Oct 2026 13:45:19 +0000
Message-ID: <580988.patch.1bafc4b98735@nixpkgs.nixlore.dev>
In-Reply-To: <580988@nixpkgs.nixlore.dev>
References: <580988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580988/commits/1bafc4b987358ea5750b4a6d82f910cd09a392cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blesh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index 8ca997e3acd0..e45f91bf5890 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "blesh";
-  version = "0.4.0-devel3-unstable-2026-09-08";
+  version = "0.4.0-devel3-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "akinomyoga";
     repo = "ble.sh";
-    rev = "d81fd54feb0d996fdff20dca27eaf0201f7015cc";
+    rev = "cb9c2c37678becc70f38adca57d0b872a7259448";
     fetchSubmodules = true;
-    hash = "sha256-meKnNtepyOXfVGq351AoCML/vcgML79R3HW2Tf9rIuk=";
+    hash = "sha256-YebP/7BJ+Ahis1LM4YC1nyymUBOG/XpqmuxkT/TROhA=";
   };
 
   nativeBuildInputs = [
