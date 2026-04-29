From: "Renato Garcia" <fgarcia.renato@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.icecream: 2.1.10 -> 2.2.0
Date: Wed, 29 Apr 2026 20:26:22 +0000
Message-ID: <514843.patch.a705f4af887f@nixpkgs.nixlore.dev>
In-Reply-To: <514843@nixpkgs.nixlore.dev>
References: <514843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514843/commits/a705f4af887f4d93f5da53ad1567a96fdceeb538
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2.2.0 - Added: noColor option for configureOutput, which disables colored output. It is set to False by default.
https://github.com/gruns/icecream/releases/tag/v2.2.0

v2.1.11 - Improved: Fixes Japanese character encoding issues
https://github.com/gruns/icecream/releases/tag/v2.1.11
---
 pkgs/development/python-modules/icecream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icecream/default.nix b/pkgs/development/python-modules/icecream/default.nix
index e232eedd65c3..6ef3825e89b4 100644
--- a/pkgs/development/python-modules/icecream/default.nix
+++ b/pkgs/development/python-modules/icecream/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "icecream";
-  version = "2.1.10";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gruns";
     repo = "icecream";
     tag = "v${version}";
-    hash = "sha256-5PFl+DIsWGbh2VR+xW/L9fYBF0VCo1B10b+mzsq85As=";
+    hash = "sha256-8y109lTvZS50sBNzsgxxyIDf5w3gAou7RK1NxiGIziQ=";
   };
 
   build-system = [ setuptools ];
