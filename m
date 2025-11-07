From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click: 8.2.1 -> 8.3.0
Date: Fri, 07 Nov 2025 06:57:59 +0000
Message-ID: <459385.patch.9ebd8d32ed8f@nixpkgs.nixlore.dev>
In-Reply-To: <459385@nixpkgs.nixlore.dev>
References: <459385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459385/commits/9ebd8d32ed8f54f56b432a36a24a6832583a7899
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index e028343fbb65..ba913b9b4595 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "click";
-  version = "8.2.1";
+  version = "8.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "click";
     tag = version;
-    hash = "sha256-3FfLKwpfkiGfY2+H2fQoZwLBqfPlV46xw2Bc4YEsyps=";
+    hash = "sha256-2zWNtK/LVIx/3W56uBDIC9gsINwdcwJ+2bNjZS6g1mk=";
   };
 
   build-system = [ flit-core ];
