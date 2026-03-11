From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yewtube: 2.12.1 -> 2.13.1
Date: Wed, 11 Mar 2026 16:02:11 +0000
Message-ID: <498921.patch.d162d7f3128b@nixpkgs.nixlore.dev>
In-Reply-To: <498921@nixpkgs.nixlore.dev>
References: <498921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498921/commits/d162d7f3128bf3500fa67d3ffadfb8c32299f75e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yewtube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yewtube/package.nix b/pkgs/by-name/ye/yewtube/package.nix
index f19f8d3f3c16..60ffe1bc4506 100644
--- a/pkgs/by-name/ye/yewtube/package.nix
+++ b/pkgs/by-name/ye/yewtube/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "yewtube";
-  version = "2.12.1";
+  version = "2.13.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mps-youtube";
     repo = "yewtube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+V9t71Z8PKioM7HWlzTB6X7EokAWgqC3fQJr5tkPdq8=";
+    hash = "sha256-aRJQMm1Ykn6bs6OTSEGMTc5N8pinuRQQ+m54XpT45As=";
   };
 
   postPatch = ''
