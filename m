From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.unsloth-zoo: 2026.11.2 -> 2026.11.4
Date: Sun, 15 Nov 2026 12:43:23 +0000
Message-ID: <588584.patch.56848c6a9a1f@nixpkgs.nixlore.dev>
In-Reply-To: <588584@nixpkgs.nixlore.dev>
References: <588584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588584/commits/56848c6a9a1f0250c08c54267dfc2e175d873eaa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/unsloth-zoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index 7c9e5670ee83..1abe585106c8 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth-zoo";
-  version = "2026.11.2";
+  version = "2026.11.4";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit (finalAttrs) version;
-    hash = "sha256-vYUhoIENyDluEO+vlc9fZWPxHvvIKtJm8324iRgw9iQ=";
+    hash = "sha256-aEvI3+b1Drv1iXwIQnrJxeVTWxv5J3l0pK85PPMOmJ4=";
   };
 
   postPatch = ''
