From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tagoio-sdk: 5.1.8 -> 5.1.9
Date: Sat, 28 Nov 2026 08:38:16 +0000
Message-ID: <594499.patch.5901cb752387@nixpkgs.nixlore.dev>
In-Reply-To: <594499@nixpkgs.nixlore.dev>
References: <594499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594499/commits/5901cb7523879a7b2a18eef8e65b853b2bc46fe6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tago-io/sdk-python/compare/v5.1.8...v5.1.9

Changelog: https://github.com/tago-io/sdk-python/releases/tag/v5.1.9
---
 pkgs/development/python-modules/tagoio-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tagoio-sdk/default.nix b/pkgs/development/python-modules/tagoio-sdk/default.nix
index 7b227b98a9fd..15a56960e626 100644
--- a/pkgs/development/python-modules/tagoio-sdk/default.nix
+++ b/pkgs/development/python-modules/tagoio-sdk/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tagoio-sdk";
-  version = "5.1.8";
+  version = "5.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tago-io";
     repo = "sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zfKm9nFWaSLfYOCzq2IOfDkDuG8N9ZTUuzaUt/Je2ro=";
+    hash = "sha256-iU1NtZSCRNUeyz4gevmc2J8e/bdVdd96Vv/YivIBi70=";
   };
 
   pythonRelaxDeps = [ "requests" ];
