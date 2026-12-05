From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioshelly: 14.0.1 -> 14.7.0
Date: Sat, 05 Dec 2026 06:46:44 +0000
Message-ID: <597822.patch.20031ccd72da@nixpkgs.nixlore.dev>
In-Reply-To: <597822@nixpkgs.nixlore.dev>
References: <597822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597822/commits/20031ccd72daae761bd99d1cda0eb27ecd0f11c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index 9b49ec710304..c4ad3c54c05a 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "14.0.1";
+  version = "14.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-ZJrHyyYyUycr3R2CgUc/I7GmnnkzIuJBy4x0I/OUP6A=";
+    hash = "sha256-om2Cp8jUYdWqhotpnQ+1kWdlD1oCTnKCbY0B3LjQdnY=";
   };
 
   build-system = [ setuptools ];
