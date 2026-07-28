From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.grpcio-reflection: 1.82.1 -> 1.83.0
Date: Tue, 28 Jul 2026 14:16:56 +0000
Message-ID: <546704.patch.60c83f713528@nixpkgs.nixlore.dev>
In-Reply-To: <546704@nixpkgs.nixlore.dev>
References: <546704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546704/commits/60c83f713528907479a02e24a4fb5fc094b12873
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-reflection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-reflection/default.nix b/pkgs/development/python-modules/grpcio-reflection/default.nix
index 7d28689e7ee0..d697034b9bb0 100644
--- a/pkgs/development/python-modules/grpcio-reflection/default.nix
+++ b/pkgs/development/python-modules/grpcio-reflection/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-reflection";
-  version = "1.82.1";
+  version = "1.83.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_reflection";
     inherit version;
-    hash = "sha256-LslD6tPhe0P44HR6XLQXs6ZDV/49m0p73Dmkwz6pgA0=";
+    hash = "sha256-aiowpGKsLDxtFJc0qP5lX6dhfBf6LNqZSQBvO/B/Wz4=";
   };
 
   build-system = [ setuptools ];
