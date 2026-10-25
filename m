From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pydaikin: 2.20.0 -> 2.21.0
Date: Sun, 25 Oct 2026 09:15:09 +0000
Message-ID: <578699.patch.f3e8bfbff2d5@nixpkgs.nixlore.dev>
In-Reply-To: <578699@nixpkgs.nixlore.dev>
References: <578699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578699/commits/f3e8bfbff2d58de335a08e3e9ab0c62165436ed3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fredrike/pydaikin/compare/v2.20.0...v2.21.0

Changelog: https://github.com/fredrike/pydaikin/releases/tag/v2.21.0
---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index bd69b22d8b99..987192f45f50 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.20.0";
+  version = "2.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hkKtfDU2FPj1KeOd/N9hyEESfsYGdXj7YZC9CYuOQ0g=";
+    hash = "sha256-P5CeyMphPVwRdZZVm2QLf6TpdwY1xUTioqACN8g2a0o=";
   };
 
   __darwinAllowLocalNetworking = true;
