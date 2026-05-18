From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trio-asyncio: 0.15.0 -> 0.16.0
Date: Mon, 18 May 2026 05:18:36 +0000
Message-ID: <521446.patch.75f73363257c@nixpkgs.nixlore.dev>
In-Reply-To: <521446@nixpkgs.nixlore.dev>
References: <521446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521446/commits/75f73363257c449f777341c013e9e29449806e84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-trio/trio-asyncio/compare/v0.15.0...v0.16.0

Changelog: https://github.com/python-trio/trio-asyncio/blob/v0.16.0/docs/source/history.rst
---
 pkgs/development/python-modules/trio-asyncio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trio-asyncio/default.nix b/pkgs/development/python-modules/trio-asyncio/default.nix
index 739fb0c2d3ee..434ca8a5552f 100644
--- a/pkgs/development/python-modules/trio-asyncio/default.nix
+++ b/pkgs/development/python-modules/trio-asyncio/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "trio-asyncio";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   # https://github.com/python-trio/trio-asyncio/issues/160
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "python-trio";
     repo = "trio-asyncio";
     tag = "v${version}";
-    hash = "sha256-6c+4sGEpCVC8wxBg+dYgkOwRAUOi/DTITrDx3M2koyE=";
+    hash = "sha256-7kp99tdJhExjg8WsfBtXJyFrKnSAtTF1fhPFxCU7eI8=";
   };
 
   postPatch = ''
