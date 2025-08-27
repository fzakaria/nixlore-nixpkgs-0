From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python-qt: 3.6.1 -> 4.0.0
Date: Wed, 27 Aug 2025 13:25:27 +0000
Message-ID: <437521.patch.fb015a02d6ca@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/fb015a02d6cae2292bb07671cfd26dd91fb7f159
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MeVisLab/pythonqt/compare/v3.6.1...v4.0.0
---
 pkgs/development/libraries/python-qt/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index a7a6bb961f19..dcb70ec928eb 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -25,14 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "python${lib.versions.majorMinor pyVersion}-qt${lib.versions.major qtVersion}";
-  version = "3.6.1-unstable-2025-11-20";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "MeVisLab";
     repo = "pythonqt";
-    # tag = "v${finalAttrs.version}";
-    rev = "fd97b4b2ca5fc94a3219b002aadfbe2e8c89f59d";
-    hash = "sha256-BAuvs23VBKt6g5gpAtMUPyikL+D3sMEpch1BLICUotc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-toN8VOPvkDTHdGRXZsU5znQ4PhbdFTK3eLi3g29736A=";
   };
 
   nativeBuildInputs = [
