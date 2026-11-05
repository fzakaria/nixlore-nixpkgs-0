From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydaikin: 2.22.0 -> 2.22.1
Date: Thu, 05 Nov 2026 00:59:36 +0000
Message-ID: <583411.patch.f6ed490f0257@nixpkgs.nixlore.dev>
In-Reply-To: <583411@nixpkgs.nixlore.dev>
References: <583411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583411/commits/f6ed490f025735924e1b425f20f5ddc9130eb9e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fredrike/pydaikin/compare/v2.22.0...v2.22.1

Changelog: https://github.com/fredrike/pydaikin/releases/tag/v2.22.1
---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index 60d21740ebd8..ab2c5e801658 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.22.0";
+  version = "2.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NMntDvAZlDg8F6TiSQd65mkBkz1CAHbBGdOvtJovdqA=";
+    hash = "sha256-UWAsoVraTXln2juc0Ypn8WezWirF4/n2GaV1PQ/6hM4=";
   };
 
   __darwinAllowLocalNetworking = true;
