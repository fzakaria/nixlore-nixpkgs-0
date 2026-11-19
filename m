From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.5.7 -> 2.5.9
Date: Thu, 19 Nov 2026 21:03:05 +0000
Message-ID: <590599.patch.ea6d8ed26baa@nixpkgs.nixlore.dev>
In-Reply-To: <590599@nixpkgs.nixlore.dev>
References: <590599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590599/commits/ea6d8ed26baae1e87da24a5d0f118c4dbe027b4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 01f9a2ededb6..84fbec7935d2 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -26,13 +26,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.5.7";
+  version = "2.5.9";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-lB7/X7ilnoIc27Ggr+xCL/B0Gb9fTHWJNE9ajfYPccI=";
+    hash = "sha256-EmwQN196wrI5Hrkz4yOryft1KAml4DKhC4O4wHIl5jY=";
   };
 
   postPatch = ''
