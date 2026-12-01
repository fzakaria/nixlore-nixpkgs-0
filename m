From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-parsers: 3.3.0 -> 3.4.0
Date: Tue, 01 Dec 2026 06:46:58 +0000
Message-ID: <595977.patch.726712c36d0b@nixpkgs.nixlore.dev>
In-Reply-To: <595977@nixpkgs.nixlore.dev>
References: <595977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595977/commits/726712c36d0b4facce3c6e6de1c08c458ef80d67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-parsers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index c1a026024216..5ef628d97020 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-parsers";
-  version = "3.3.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "onvif-parsers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h8EyMwDyNSeUv43pvirOkI46yK6mjZQBNsyOoAysHUo=";
+    hash = "sha256-wZ+M7VIauOKI5COxnV0llaPDYBdAGfw44fSyd5ZoPWQ=";
   };
 
   build-system = [ setuptools ];
