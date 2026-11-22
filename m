From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frigidaire: 1.0.1 -> 1.0.2
Date: Sun, 22 Nov 2026 11:21:41 +0000
Message-ID: <591709.patch.8f9a6e88cff6@nixpkgs.nixlore.dev>
In-Reply-To: <591709@nixpkgs.nixlore.dev>
References: <591709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591709/commits/8f9a6e88cff62564519cdc533c438665db965ee2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bm1549/frigidaire/compare/1.0.1...1.0.2

Changelog: https://github.com/bm1549/frigidaire/releases/tag/1.0.2
---
 pkgs/development/python-modules/frigidaire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/frigidaire/default.nix b/pkgs/development/python-modules/frigidaire/default.nix
index c60225567819..d8337a847dc5 100644
--- a/pkgs/development/python-modules/frigidaire/default.nix
+++ b/pkgs/development/python-modules/frigidaire/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "frigidaire";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bm1549";
     repo = "frigidaire";
     tag = finalAttrs.version;
-    hash = "sha256-j2p/vPQ0J25qJkIiBLKZ1pTVRTaTkHmy5A+u9y6MyT8=";
+    hash = "sha256-CDFbMHKITkayYSAIQneMmC9bnBpkocxqDa8iULAON7w=";
   };
 
   postPatch = ''
