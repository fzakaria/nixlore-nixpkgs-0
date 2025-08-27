From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python-qt: 3.6.1 -> 3.6.1-unstable-2025-11-20
Date: Wed, 27 Aug 2025 13:25:25 +0000
Message-ID: <437521.patch.0246b9d266d3@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/0246b9d266d382a5b8ca22e762e2cfa8ea20866e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix Qt6.10.1 support
---
 pkgs/development/libraries/python-qt/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index 9c839431b407..6af856a24fcb 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -25,13 +25,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "python-qt";
-  version = "3.6.1";
+  version = "3.6.1-unstable-2025-11-20";
 
   src = fetchFromGitHub {
     owner = "MeVisLab";
     repo = "pythonqt";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-OYFQtDGq+d32RQ0vChRKH//O9QgQPLMd1he8X3zCi+U=";
+    # tag = "v${finalAttrs.version}";
+    rev = "fd97b4b2ca5fc94a3219b002aadfbe2e8c89f59d";
+    hash = "sha256-BAuvs23VBKt6g5gpAtMUPyikL+D3sMEpch1BLICUotc=";
   };
 
   nativeBuildInputs = [
