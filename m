From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] python3Packages.victron-vrm: 0.1.13 -> 0.1.14
Date: Fri, 23 Oct 2026 20:24:20 +0000
Message-ID: <578029.patch.4fb89aa27d7e@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/4fb89aa27d7e5bcbc224880450c54d3b1fa47cff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KSoft-Si/vrm-client/compare/v0.1.13...v0.1.14

Changelog: https://github.com/KSoft-Si/vrm-client/releases/tag/v0.1.14
---
 pkgs/development/python-modules/victron-vrm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-vrm/default.nix b/pkgs/development/python-modules/victron-vrm/default.nix
index a3c30070d344..b82521d76052 100644
--- a/pkgs/development/python-modules/victron-vrm/default.nix
+++ b/pkgs/development/python-modules/victron-vrm/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "victron-vrm";
-  version = "0.1.13";
+  version = "0.1.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KSoft-Si";
     repo = "vrm-client";
     tag = "v${version}";
-    hash = "sha256-bkQeIlTXy0970+tw7BRK8tllaCulOlsbEmMWa8jR2S8=";
+    hash = "sha256-uDQGfb5VM7ZAjWYr+3XGu1Z7RsOom4BNSvWU5AWtY/o=";
   };
 
   build-system = [ hatchling ];
