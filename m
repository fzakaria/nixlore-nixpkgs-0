From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261127 -> 1.1.2.20261129
Date: Mon, 30 Nov 2026 08:58:41 +0000
Message-ID: <595471.patch.e2c298972d7d@nixpkgs.nixlore.dev>
In-Reply-To: <595471@nixpkgs.nixlore.dev>
References: <595471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595471/commits/e2c298972d7d82ee5c8c6bb11f988e93a9e45d2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261129-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 199d07ac8f48..6ffd3226598e 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261127";
+  version = "1.1.2.20261129";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-y0rCsdpu6MDkyLBg3FlQoFukuIUG3gb9dAB0keSmCLE=";
+    hash = "sha256-P3ZqJ8EhnRSC3YR/T53dJmlOXD8AuznXdAnAZ9ePAr0=";
   };
 
   postPatch = ''
