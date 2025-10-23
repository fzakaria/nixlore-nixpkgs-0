From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistletoe: 1.5.1 -> 1.6.0
Date: Thu, 23 Oct 2025 05:08:43 +0000
Message-ID: <454774.patch.236ee270d5ee@nixpkgs.nixlore.dev>
In-Reply-To: <454774@nixpkgs.nixlore.dev>
References: <454774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454774/commits/236ee270d5ee08ce823cc3a7c9c0da2310e4a944
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistletoe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistletoe/default.nix b/pkgs/development/python-modules/mistletoe/default.nix
index c1497b121808..f7b78129ef29 100644
--- a/pkgs/development/python-modules/mistletoe/default.nix
+++ b/pkgs/development/python-modules/mistletoe/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "mistletoe";
-  version = "1.5.1";
+  version = "1.6.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "miyuchina";
     repo = "mistletoe";
     tag = "v${version}";
-    hash = "sha256-h2gKvh3P4pUUPwVYTIjz43/3CwZdWbhO3aJnwFBNR+Q=";
+    hash = "sha256-L3jTPc5TZ/0oBUfoNoB/6QdUhMSlTsS5O6K18JrBhJE=";
   };
 
   pythonImportsCheck = [ "mistletoe" ];
