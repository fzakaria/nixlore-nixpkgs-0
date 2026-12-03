From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.aiomelcloudhome: 0.3.2 -> 0.3.3
Date: Thu, 03 Dec 2026 01:24:36 +0000
Message-ID: <596878.patch.c90639a45fd0@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/c90639a45fd0c894179e86b6f56fa1e215504a4c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/aiomelcloudhome/compare/v0.3.2...v0.3.3

Changelog: https://github.com/erwindouna/aiomelcloudhome/releases/tag/v0.3.3
---
 pkgs/development/python-modules/aiomelcloudhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index d1553592937b..d86227546608 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomelcloudhome";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "aiomelcloudhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQcEas+svGxp9/qSPv4TiB15f2y25XtLsEr5dCtdpek=";
+    hash = "sha256-KlyCoCIl5/8dVcqlKR1cuQwvvMT5moAxw9LqlLa/2Xw=";
   };
 
   build-system = [ hatchling ];
