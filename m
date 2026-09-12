From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primer3-py: 2.3.0 -> 2.3.1
Date: Sat, 12 Sep 2026 07:58:00 +0000
Message-ID: <562514.patch.154400cb0b14@nixpkgs.nixlore.dev>
In-Reply-To: <562514@nixpkgs.nixlore.dev>
References: <562514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562514/commits/154400cb0b14fb790c78216c4973340bbf8dfe57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libnano/primer3-py/compare/v2.3.0...v2.3.1

Changelog: https://github.com/libnano/primer3-py/blob/v2.3.1/CHANGES
---
 pkgs/development/python-modules/primer3-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/primer3-py/default.nix b/pkgs/development/python-modules/primer3-py/default.nix
index 3a8228698d47..55e04244be4e 100644
--- a/pkgs/development/python-modules/primer3-py/default.nix
+++ b/pkgs/development/python-modules/primer3-py/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primer3-py";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "libnano";
     repo = "primer3-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HL/kFpz5xvFDKgef2+AI/qjs2jakl00qfPSABYMGyrI=";
+    hash = "sha256-FOHm7cwTHSR5rN+vavuMLCJREEGXrLqAMhKmHiCZuLM=";
   };
 
   postPatch = ''
