From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.functions-framework: 3.9.2 -> 3.10.0
Date: Sat, 15 Nov 2025 22:21:50 +0000
Message-ID: <462062.patch.e3fb6018e9f7@nixpkgs.nixlore.dev>
In-Reply-To: <462062@nixpkgs.nixlore.dev>
References: <462062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462062/commits/e3fb6018e9f70bbdd708321e49a5e3df335199d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GoogleCloudPlatform/functions-framework-python/compare/v3.9.2...v3.10.0

Changelog: https://github.com/GoogleCloudPlatform/functions-framework-python/blob/v3.10.0/CHANGELOG.md
---
 .../python-modules/functions-framework/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/functions-framework/default.nix b/pkgs/development/python-modules/functions-framework/default.nix
index 7eb5d55ec7e9..be1135a67db1 100644
--- a/pkgs/development/python-modules/functions-framework/default.nix
+++ b/pkgs/development/python-modules/functions-framework/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "functions-framework";
-  version = "3.9.2";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "functions-framework-python";
     tag = "v${version}";
-    hash = "sha256-TvC+URJtsquBX/5F5Z2Nw/4sD3hsvF2c/jlv87lGjfM=";
+    hash = "sha256-wH/6EOxdmEHq799MWcDyqdrgiurOHFFv7+cE9mWHhl0=";
   };
 
   build-system = [ setuptools ];
