From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drawsvg: 2.4.2 -> 2.5.1
Date: Sun, 22 Nov 2026 11:21:21 +0000
Message-ID: <591706.patch.c06ca2f2127f@nixpkgs.nixlore.dev>
In-Reply-To: <591706@nixpkgs.nixlore.dev>
References: <591706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591706/commits/c06ca2f2127fdab0c35a6b3ba324f00793c6f941
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cduck/drawsvg/compare/2.4.2...2.5.1
---
 pkgs/development/python-modules/drawsvg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drawsvg/default.nix b/pkgs/development/python-modules/drawsvg/default.nix
index 2e5044ef480e..2b0f19279f61 100644
--- a/pkgs/development/python-modules/drawsvg/default.nix
+++ b/pkgs/development/python-modules/drawsvg/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "drawsvg";
-  version = "2.4.2";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cduck";
     repo = "drawsvg";
     tag = finalAttrs.version;
-    hash = "sha256-njRISJug6EyyN7IEunjLT81n2a7VJKlD96NFbN5oIoQ=";
+    hash = "sha256-nkhZHFXpU2D6dIKsQ0VlhfnvMMcaHuViGouEO4bEae0=";
   };
 
   build-system = [ setuptools ];
