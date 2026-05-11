From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydaikin: 2.18.1 -> 2.18.2
Date: Mon, 11 May 2026 04:39:11 +0000
Message-ID: <518928.patch.46b902557dd2@nixpkgs.nixlore.dev>
In-Reply-To: <518928@nixpkgs.nixlore.dev>
References: <518928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518928/commits/46b902557dd2e9223c251aec37c390c0646a13c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index 079f555fcd67..9035274727fb 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.18.1";
+  version = "2.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sTcdgbthDAyyWLxPtS344xR8a7UoN+zrfes6FXSo9g4=";
+    hash = "sha256-oH7JcMOmMMhMFzp162lLP0A1yG4rcBPAGebEBGeWQhA=";
   };
 
   __darwinAllowLocalNetworking = true;
