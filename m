From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sievelib: 1.4.3 -> 1.5.0
Date: Tue, 03 Mar 2026 05:08:04 +0000
Message-ID: <496092.patch.1de52d704b5c@nixpkgs.nixlore.dev>
In-Reply-To: <496092@nixpkgs.nixlore.dev>
References: <496092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496092/commits/1de52d704b5ced07e686ac7f8f0674c9ad8b47a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sievelib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
index e83a1845193b..0f2f70b19e68 100644
--- a/pkgs/development/python-modules/sievelib/default.nix
+++ b/pkgs/development/python-modules/sievelib/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "sievelib";
-  version = "1.4.3";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-bFemWvAc6WbJCxPlLxT7+acDd2egcbg4FHTMWrIxBPQ=";
+    hash = "sha256-Kvuq8lA6/pEt4IgeTFdzg+b5D4dikx+00y8rVBI85FA=";
   };
 
   build-system = [ setuptools-scm ];
