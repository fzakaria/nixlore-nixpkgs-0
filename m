From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.publicsuffixlist: 1.1.2.20261208 -> 1.1.2.20261209
Date: Wed, 09 Dec 2026 07:33:19 +0000
Message-ID: <599720.patch.8f49f38e3681@nixpkgs.nixlore.dev>
In-Reply-To: <599720@nixpkgs.nixlore.dev>
References: <599720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599720/commits/8f49f38e36813565d3d11d3714c035a9816b9aa7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261209-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 6aebdd346117..46ce23167f57 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261208";
+  version = "1.1.2.20261209";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-0KO1j9MEwyqwXSdB/6KygvJ4xkb+BMp3q3JDXbSZo6g=";
+    hash = "sha256-dxOVCOv48wKJhQ7xET9FS26jfHcMLdOeqrCwqXg5T+k=";
   };
 
   postPatch = ''
