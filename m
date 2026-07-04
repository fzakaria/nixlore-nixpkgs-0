From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] [Backport release-26.05] tmuxp: 1.71.0 -> 1.73.0
Date: Sat, 04 Jul 2026 22:21:21 +0000
Message-ID: <538510.patch.1b36b9bd5028@nixpkgs.nixlore.dev>
In-Reply-To: <538510@nixpkgs.nixlore.dev>
References: <538510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538510/commits/1b36b9bd5028b33bd42085ce497f6201b4ed2478
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tmux-python/tmuxp/raw/v1.73.0/CHANGES
(cherry picked from commit 4055b857d7a3c7fa62f624fe3cbc89182ca6c005)
---
 pkgs/by-name/tm/tmuxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index af15e89c0bdc..621044b3d72f 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tmuxp";
-  version = "1.71.0";
+  version = "1.73.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-+Nsr4gNem/gB6ZMre53rfuM8Kwkiu86aGJmrxiFRorY=";
+    hash = "sha256-UExY0hC7HDWeISQ/mMZLMcMnqDko4i188MyoDbNePZc=";
   };
 
   build-system = with python3Packages; [
