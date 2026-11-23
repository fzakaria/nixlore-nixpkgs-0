From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.16.3 -> 1.16.4
Date: Mon, 23 Nov 2026 18:15:19 +0000
Message-ID: <592208.patch.538b4c668d56@nixpkgs.nixlore.dev>
In-Reply-To: <592208@nixpkgs.nixlore.dev>
References: <592208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592208/commits/538b4c668d566672bc1cd9d1aead765c2d59e959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.16.3...1.16.4

Changelog: https://github.com/tox-dev/turbohtml/blob/1.16.4/docs/changelog.rst
---
 pkgs/development/python-modules/turbohtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index cfc82ce14f18..144a9c11d483 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -30,14 +30,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.16.3";
+  version = "1.16.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-gvkHxP1+XSCwxhu7SmkAC6WxRrjrbmroCdzYYdNtaqc=";
+    hash = "sha256-syxJdXQClkp0PdWwbZitA0EljzLY3jsM4CJNhHfCDoo=";
   };
 
   postPatch = ''
