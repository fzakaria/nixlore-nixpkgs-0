From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.1.32 -> 3.1.33
Date: Wed, 21 Jan 2026 07:10:10 +0000
Message-ID: <482188.patch.46a67f61ac18@nixpkgs.nixlore.dev>
In-Reply-To: <482188@nixpkgs.nixlore.dev>
References: <482188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482188/commits/46a67f61ac18cb1cfb3a49445e4917ac54fb4af5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.32...3.1.33

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.33/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 1494d0ac77c5..2370cea3272b 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.32";
+  version = "3.1.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-ELXBgIBR4RwW1mB6zN6t7ayoohwnvRzjQph9MJXSPRc=";
+    hash = "sha256-S8/KcG+ivdVN3hucLjntJzxgSLQSYqVxSrxb/uhcsHM=";
   };
 
   build-system = [ setuptools ];
