From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flatten-dict: 0.4.2 -> 0.5.0
Date: Wed, 06 May 2026 18:34:46 +0000
Message-ID: <517402.patch.b646c6cd9b85@nixpkgs.nixlore.dev>
In-Reply-To: <517402@nixpkgs.nixlore.dev>
References: <517402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517402/commits/b646c6cd9b85d9d62dd893f536dd3b04cce01a7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flatten-dict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flatten-dict/default.nix b/pkgs/development/python-modules/flatten-dict/default.nix
index c9dd82e15e0a..c9a55c0b5e58 100644
--- a/pkgs/development/python-modules/flatten-dict/default.nix
+++ b/pkgs/development/python-modules/flatten-dict/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "flatten-dict";
-  version = "0.4.2";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ianlini";
     repo = "flatten-dict";
     rev = version;
-    hash = "sha256-uHenKoD4eLm9sMREVuV0BB/oUgh4NMiuj+IWd0hlxNQ=";
+    hash = "sha256-wzCuTnLOOeybhBPcyyPNPKWoJBHwaKkmARTzlg87wtU=";
   };
 
   nativeBuildInputs = [ poetry-core ];
