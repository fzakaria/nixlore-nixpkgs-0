From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.axis: 74 -> 75
Date: Tue, 17 Nov 2026 00:02:04 +0000
Message-ID: <589248.patch.4c1ee9556dc4@nixpkgs.nixlore.dev>
In-Reply-To: <589248@nixpkgs.nixlore.dev>
References: <589248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589248/commits/4c1ee9556dc4c20818d22ef30803a43c7e4041ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Kane610/axis/releases/tag/v75
---
 pkgs/development/python-modules/axis/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index a5ccc6d91180..b82bacb69a6d 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "axis";
-  version = "74";
+  version = "75";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,13 +25,13 @@ buildPythonPackage (finalAttrs: {
     owner = "Kane610";
     repo = "axis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fWhQe4NklAva4znXUwYhrMdC/VCu4oZgwsyGuGd9csk=";
+    hash = "sha256-VQ1voiVwRGOvCN8gpMRfOxTgD0DTww6ir9tqUFfoxjo=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==82.0.1" "setuptools" \
-      --replace-fail "wheel==0.47.0" "wheel"
+      --replace-fail "setuptools==84.2.1" "setuptools" \
+      --replace-fail "wheel==0.48.0" "wheel"
   '';
 
   build-system = [ setuptools ];
