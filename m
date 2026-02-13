From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-dso: 2.12.2 -> 2.12.3
Date: Fri, 13 Feb 2026 06:35:43 +0000
Message-ID: <490025.patch.9409e202bffc@nixpkgs.nixlore.dev>
In-Reply-To: <490025@nixpkgs.nixlore.dev>
References: <490025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490025/commits/9409e202bffc623499eb689880324353b67e8cc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools-dso/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-dso/default.nix b/pkgs/development/python-modules/setuptools-dso/default.nix
index 5c33d1fd89b8..4c506a4d9547 100644
--- a/pkgs/development/python-modules/setuptools-dso/default.nix
+++ b/pkgs/development/python-modules/setuptools-dso/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "setuptools-dso";
-  version = "2.12.2";
+  version = "2.12.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "epics-base";
     repo = "setuptools_dso";
     tag = version;
-    hash = "sha256-YYm3mTA443vcD/4vHa7EgPzvDDzBic64NWWJDQYQHKs=";
+    hash = "sha256-M2Gca1QA9fuSvnzKLqY/RaN+NBRAiThl0tkdMbrhGVo=";
   };
 
   build-system = [ setuptools ];
