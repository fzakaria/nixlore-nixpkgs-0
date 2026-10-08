From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-api4: 5.47.0 -> 5.48.0
Date: Thu, 08 Oct 2026 12:33:02 +0000
Message-ID: <571703.patch.fb49884d18f8@nixpkgs.nixlore.dev>
In-Reply-To: <571703@nixpkgs.nixlore.dev>
References: <571703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571703/commits/fb49884d18f8d7681aec2d1823cef72cd6879b96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linode/linode_api4-python/compare/v5.47.0...v5.48.0

Changelog: https://github.com/linode/linode_api4-python/releases/tag/v5.48.0
---
 pkgs/development/python-modules/linode-api4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-api4/default.nix b/pkgs/development/python-modules/linode-api4/default.nix
index 22e74317bb89..86376f20a045 100644
--- a/pkgs/development/python-modules/linode-api4/default.nix
+++ b/pkgs/development/python-modules/linode-api4/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linode-api4";
-  version = "5.47.0";
+  version = "5.48.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "linode";
     repo = "linode_api4-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fGfRQI7RL6SAum9uLbLvbNCssHzB3EZWyth79wns73w=";
+    hash = "sha256-NkSSiVSA2IsfgOn7bXvzw4xeteYQYIY2pX+jnv7UB/A=";
   };
 
   build-system = [ setuptools ];
