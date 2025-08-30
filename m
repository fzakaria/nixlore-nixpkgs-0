From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colored: 2.2.3 -> 2.3.1
Date: Sat, 30 Aug 2025 14:54:33 +0000
Message-ID: <438636.patch.80656b677ee2@nixpkgs.nixlore.dev>
In-Reply-To: <438636@nixpkgs.nixlore.dev>
References: <438636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438636/commits/80656b677ee20df14e2e63e3b183ea8046c89e78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colored/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colored/default.nix b/pkgs/development/python-modules/colored/default.nix
index 18306a65bb98..67d966989f13 100644
--- a/pkgs/development/python-modules/colored/default.nix
+++ b/pkgs/development/python-modules/colored/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "colored";
-  version = "2.2.3";
+  version = "2.3.1";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "dslackw";
     repo = "colored";
     rev = "refs/tags/${version}";
-    hash = "sha256-4APFAIN+cmPPd6qbqVC9iU4YntNEjoPbJXZywG1hsBY=";
+    hash = "sha256-PPaPw7pCZJeBz6h5omZ+kcRXsqi6ncLYGM7FNfZ0r4w=";
   };
 
   nativeBuildInputs = [ flit-core ];
