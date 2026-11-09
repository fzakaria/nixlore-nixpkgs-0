From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-settings: 3.5.1 -> 3.5.2
Date: Mon, 09 Nov 2026 10:40:27 +0000
Message-ID: <585374.patch.27b25800d1b7@nixpkgs.nixlore.dev>
In-Reply-To: <585374@nixpkgs.nixlore.dev>
References: <585374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585374/commits/27b25800d1b71fe2c8853e8ce652e000955cf902
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/williballenthin/ida-settings/compare/v3.5.1...v3.5.2

Changelog: https://github.com/williballenthin/ida-settings/releases/tag/v3.5.2
---
 pkgs/development/python-modules/ida-settings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-settings/default.nix b/pkgs/development/python-modules/ida-settings/default.nix
index 154c5dfc35b1..e1cd1875ef5c 100644
--- a/pkgs/development/python-modules/ida-settings/default.nix
+++ b/pkgs/development/python-modules/ida-settings/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-settings";
-  version = "3.5.1";
+  version = "3.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "williballenthin";
     repo = "ida-settings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-InMHWKshBwkx1xrr6yW/K6EmmifUzuRFGJZhwpwVYqc=";
+    hash = "sha256-GSBMUmkafioskIjGVP78Jl0lhCgY+Yg7bWVG6bjWn8k=";
   };
 
   postPatch = ''
