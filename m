From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-parsers: 2.3.1 -> 2.4.0
Date: Thu, 03 Sep 2026 03:51:40 +0000
Message-ID: <559365.patch.c238656ac306@nixpkgs.nixlore.dev>
In-Reply-To: <559365@nixpkgs.nixlore.dev>
References: <559365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559365/commits/c238656ac306df745cd938441dd8d9784fc56606
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-parsers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index 3e0540b074ed..5d5aa4fcd583 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-parsers";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "onvif-parsers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LJzkjXBd7V12lrUuaHMlddGjD1BJq7kbPW+VVoQ4Qq4=";
+    hash = "sha256-Z5BOezQUtzKl0U6det0+JsvwtsiWxLEc+3SUVKzALl0=";
   };
 
   build-system = [ setuptools ];
