From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iocx: 0.7.6 -> 0.7.6.1
Date: Fri, 28 Aug 2026 15:01:18 +0000
Message-ID: <557426.patch.635e9d355527@nixpkgs.nixlore.dev>
In-Reply-To: <557426@nixpkgs.nixlore.dev>
References: <557426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557426/commits/635e9d35552784b8f07a607f19533eaf1d145b87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iocx-dev/iocx/compare/v0.7.6...v0.7.6.1

Changelog: https://github.com/iocx-dev/iocx/releases/tag/v0.7.6.1
---
 pkgs/development/python-modules/iocx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iocx/default.nix b/pkgs/development/python-modules/iocx/default.nix
index bc611bf095b6..fd07d6a7994e 100644
--- a/pkgs/development/python-modules/iocx/default.nix
+++ b/pkgs/development/python-modules/iocx/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iocx";
-  version = "0.7.6";
+  version = "0.7.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iocx-dev";
     repo = "iocx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-93QAGGC+mVBVoV1iWxsiPbuyzy4SYPTWbQtwOlxVCXE=";
+    hash = "sha256-djhw3AF68IAhHW3TE/wRwQWi/3E/B6bopVqLWPTIpyA=";
   };
 
   build-system = [ setuptools ];
