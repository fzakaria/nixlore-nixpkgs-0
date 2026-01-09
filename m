From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.1.27 -> 3.1.28
Date: Fri, 09 Jan 2026 08:42:45 +0000
Message-ID: <478328.patch.a6b07c0a66d2@nixpkgs.nixlore.dev>
In-Reply-To: <478328@nixpkgs.nixlore.dev>
References: <478328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478328/commits/a6b07c0a66d2c42894670995676c81fec3a0f076
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.27...3.1.28

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.28/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 33055fc29629..2e1f1bd0ba30 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.27";
+  version = "3.1.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-MHlWxmu74/+U8AevIPMOx/QdX26E8rlFrF7m8nIiwCU=";
+    hash = "sha256-Mbvk7ki/WOFCMiOVUjsaSTggzm/osLs63m9861JOrKA=";
   };
 
   build-system = [ setuptools ];
