From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plantuml-markdown: 3.11.2 -> 3.11.6
Date: Tue, 29 Sep 2026 16:50:12 +0000
Message-ID: <568320.patch.681d040865c8@nixpkgs.nixlore.dev>
In-Reply-To: <568320@nixpkgs.nixlore.dev>
References: <568320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568320/commits/681d040865c8c158b3b4c4ccb3b1f1fdcbb154a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plantuml-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plantuml-markdown/default.nix b/pkgs/development/python-modules/plantuml-markdown/default.nix
index 777c49df870e..27d84580a415 100644
--- a/pkgs/development/python-modules/plantuml-markdown/default.nix
+++ b/pkgs/development/python-modules/plantuml-markdown/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "plantuml-markdown";
-  version = "3.11.2";
+  version = "3.11.6";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mikitex70";
     repo = "plantuml-markdown";
     tag = version;
-    hash = "sha256-GyV9EHEyW75OWj4iG4MsNV5wEvygaBz4GpyxOzIB8oY=";
+    hash = "sha256-+k1mRG5MJGJFHHm6IzzwbvcmPFKKRWr7vXsX8vIXOEE=";
   };
 
   postPatch = ''
