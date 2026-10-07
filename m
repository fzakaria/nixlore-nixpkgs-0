From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cattrs: 26.1.0 -> 26.2.1
Date: Wed, 07 Oct 2026 20:29:19 +0000
Message-ID: <571488.patch.7acd331ae7dc@nixpkgs.nixlore.dev>
In-Reply-To: <571488@nixpkgs.nixlore.dev>
References: <571488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571488/commits/7acd331ae7dc8eb8be4ed16a85e291d5122fbc9a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-attrs/cattrs/compare/v26.1.0...v26.2.1

Changelog: https://github.com/python-attrs/cattrs/blob/v26.2.1/HISTORY.md
---
 pkgs/development/python-modules/cattrs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index 255ea87bec76..f931110e85ce 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -25,14 +25,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cattrs";
-  version = "26.1.0";
+  version = "26.2.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "python-attrs";
     repo = "cattrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i1C7TvtQhiEZPi4YELxPHkiz33nNw2rtgRTqs98PVlc=";
+    hash = "sha256-MgG6Plq/IPIRpiQ6Uk1VqS0FV9++jBjiFeakQTeuMuA=";
   };
 
   postPatch = ''
