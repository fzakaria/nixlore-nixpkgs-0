From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrfxtrx: 0.32.0 -> 0.34.0
Date: Sat, 07 Mar 2026 18:01:37 +0000
Message-ID: <497654.patch.ace2fd6664ab@nixpkgs.nixlore.dev>
In-Reply-To: <497654@nixpkgs.nixlore.dev>
References: <497654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497654/commits/ace2fd6664abc20b94147f87abd2f29de2db3d85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrfxtrx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrfxtrx/default.nix b/pkgs/development/python-modules/pyrfxtrx/default.nix
index eca156d9383b..1d8f8a54e337 100644
--- a/pkgs/development/python-modules/pyrfxtrx/default.nix
+++ b/pkgs/development/python-modules/pyrfxtrx/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyrfxtrx";
-  version = "0.32.0";
+  version = "0.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyRFXtrx";
     tag = version;
-    hash = "sha256-6gD6ch7DyaD9nCY/VfyJHmV4gEDPsDfVKjNaNedmVVE=";
+    hash = "sha256-JMAQhJP7U9xSoax3EvvlP5yrTWcteyoNjLKOxgi3Dvg=";
   };
 
   build-system = [ setuptools ];
