From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anthropic: 0.55.0 -> 0.59.0
Date: Mon, 28 Jul 2025 00:03:40 +0000
Message-ID: <428948.patch.c4968b978ae4@nixpkgs.nixlore.dev>
In-Reply-To: <428948@nixpkgs.nixlore.dev>
References: <428948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428948/commits/c4968b978ae4d8b4ee2f5e270fccea3d9b65d415
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/anthropic-sdk-python/releases/tag/v0.59.0
---
 pkgs/development/python-modules/anthropic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 01fa791b7ec4..8f4ff4d62bb3 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.55.0";
+  version = "0.59.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-2IdsWNQdp4Cr6xP1MDnj5EN/jyGcxuc5bTKg349DpI8=";
+    hash = "sha256-JUgJB0+9zfmj3asjn7FOozNB9STkKEvObbTP3KLDV+M=";
   };
 
   postPatch = ''
