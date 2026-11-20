From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-parsers: 3.2.0 -> 3.3.0
Date: Fri, 20 Nov 2026 23:23:28 +0000
Message-ID: <591065.patch.37aec401becf@nixpkgs.nixlore.dev>
In-Reply-To: <591065@nixpkgs.nixlore.dev>
References: <591065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591065/commits/37aec401becf130317523f4f286c986538f45c21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-parsers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index bb3d65bd8b67..c1a026024216 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-parsers";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "onvif-parsers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LAoxrr5E5QLqoa1UB0rCkic93xORGC9vnxfHS7Cr6+s=";
+    hash = "sha256-h8EyMwDyNSeUv43pvirOkI46yK6mjZQBNsyOoAysHUo=";
   };
 
   build-system = [ setuptools ];
