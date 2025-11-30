From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ziafont: 0.10 -> 0.11
Date: Sun, 30 Nov 2025 23:57:32 +0000
Message-ID: <466686.patch.ab67a6ad980c@nixpkgs.nixlore.dev>
In-Reply-To: <466686@nixpkgs.nixlore.dev>
References: <466686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466686/commits/ab67a6ad980cfbbf6af7829fff4c20dc24332e92
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ziafont/checkfonts.nix | 4 ++++
 pkgs/development/python-modules/ziafont/default.nix    | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ziafont/checkfonts.nix b/pkgs/development/python-modules/ziafont/checkfonts.nix
index 773d8a1ea066..ff077c1d5a6e 100644
--- a/pkgs/development/python-modules/ziafont/checkfonts.nix
+++ b/pkgs/development/python-modules/ziafont/checkfonts.nix
@@ -85,4 +85,8 @@
     url = "https://github.com/google/fonts/raw/main/ofl/arizonia/Arizonia-Regular.ttf";
     hash = "sha256-jfHBC8FdCroUXUWZwlyvrYPbaG0s76QmGfBptvG7zmI=";
   }
+  {
+    url = "https://mirrors.ctan.org/fonts/cinzel/truetype/CinzelDecorative-Regular.ttf";
+    hash = "sha256-OKi38GSSsvwkC5pFs/uDyZWpydVIKZ7AIjma8nfJDEY=";
+  }
 ]
diff --git a/pkgs/development/python-modules/ziafont/default.nix b/pkgs/development/python-modules/ziafont/default.nix
index 4b6aac44ea95..7f410130530c 100644
--- a/pkgs/development/python-modules/ziafont/default.nix
+++ b/pkgs/development/python-modules/ziafont/default.nix
@@ -11,7 +11,7 @@
 }:
 buildPythonPackage rec {
   pname = "ziafont";
-  version = "0.10";
+  version = "0.11";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "cdelker";
     repo = "ziafont";
     tag = version;
-    hash = "sha256-tDwl+2EChzBDCFcZW71r4eSKyazlJSv7tRX6soPNSuY=";
+    hash = "sha256-KjJ+/Yo5mLV6m7Y0eIGHECH0RvdI+eaFTccDmytNTKI=";
   };
 
   build-system = [ setuptools ];
