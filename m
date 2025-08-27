From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.ropper: add changelog to meta
Date: Wed, 27 Aug 2025 14:22:37 +0000
Message-ID: <437537.patch.0dacf5741eaf@nixpkgs.nixlore.dev>
In-Reply-To: <437537@nixpkgs.nixlore.dev>
References: <437537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437537/commits/0dacf5741eaf6e6957d69a1fb165ab95717968d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ropper/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ropper/default.nix b/pkgs/development/python-modules/ropper/default.nix
index dac88fd1c4c0..56ec4b5ebc43 100644
--- a/pkgs/development/python-modules/ropper/default.nix
+++ b/pkgs/development/python-modules/ropper/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sashs";
     repo = "Ropper";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-MOAbACLDdeKCMV4K/n1rAQlxDN0JoDIiUF6Zr3yPw8o=";
   };
 
@@ -36,9 +36,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Show information about files in different file formats";
-    mainProgram = "ropper";
     homepage = "https://scoding.de/ropper/";
+    changelog = "https://github.com/sashs/Ropper/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bennofs ];
+    mainProgram = "ropper";
   };
 }
