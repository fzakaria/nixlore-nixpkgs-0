From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-api4: 5.46.1 -> 5.47.0
Date: Sun, 13 Sep 2026 06:47:09 +0000
Message-ID: <562793.patch.341810764c09@nixpkgs.nixlore.dev>
In-Reply-To: <562793@nixpkgs.nixlore.dev>
References: <562793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562793/commits/341810764c09a3ee864d6f50d411606c15d7ff24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linode/linode_api4-python/compare/v5.46.1...v5.47.0

Changelog: https://github.com/linode/linode_api4-python/releases/tag/v5.47.0
---
 pkgs/development/python-modules/linode-api4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-api4/default.nix b/pkgs/development/python-modules/linode-api4/default.nix
index 35068a5282ce..22e74317bb89 100644
--- a/pkgs/development/python-modules/linode-api4/default.nix
+++ b/pkgs/development/python-modules/linode-api4/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linode-api4";
-  version = "5.46.1";
+  version = "5.47.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "linode";
     repo = "linode_api4-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3nWRWufvUm3o2f1uEUh2QDIYGq4eRWZUnLzv3KF2VyM=";
+    hash = "sha256-fGfRQI7RL6SAum9uLbLvbNCssHzB3EZWyth79wns73w=";
   };
 
   build-system = [ setuptools ];
