From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyopen-wakeword: 1.0.1 -> 1.1.0
Date: Tue, 28 Oct 2025 16:09:09 +0000
Message-ID: <456484.patch.ddb72835d486@nixpkgs.nixlore.dev>
In-Reply-To: <456484@nixpkgs.nixlore.dev>
References: <456484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456484/commits/ddb72835d4865ec366f0805e0e287ef5d824c145
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/pyopen-wakeword/blob/v1.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyopen-wakeword/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
index 79114e2b493a..f2e83dc12b6e 100644
--- a/pkgs/development/python-modules/pyopen-wakeword/default.nix
+++ b/pkgs/development/python-modules/pyopen-wakeword/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyopen-wakeword";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pyopen-wakeword";
     tag = "v${version}";
-    hash = "sha256-LJ0pHP4nsTx3GPuWUwOwNuXR9tUKABqSHnLSvMlfm1Y=";
+    hash = "sha256-czFDuIZ10aetr6frkKSozPjS7zMeNJ5/WVLA7Ib1CaI=";
   };
 
   postPatch = ''
