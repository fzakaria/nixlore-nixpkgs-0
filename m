From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aionanoleaf2: 1.2.0 -> 1.2.1
Date: Fri, 30 Oct 2026 12:33:01 +0000
Message-ID: <580960.patch.b0ecdf7e3d49@nixpkgs.nixlore.dev>
In-Reply-To: <580960@nixpkgs.nixlore.dev>
References: <580960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580960/commits/b0ecdf7e3d495fe585e040a7fb0ff8a40ba8ab2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/loebi-ch/aionanoleaf2/compare/v1.2.0...v1.2.1

Changelog: https://github.com/loebi-ch/aionanoleaf2/releases/tag/v1.2.1
---
 pkgs/development/python-modules/aionanoleaf2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionanoleaf2/default.nix b/pkgs/development/python-modules/aionanoleaf2/default.nix
index 4cea6b47d985..1ab473d05f12 100644
--- a/pkgs/development/python-modules/aionanoleaf2/default.nix
+++ b/pkgs/development/python-modules/aionanoleaf2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aionanoleaf2";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "loebi-ch";
     repo = "aionanoleaf2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+t7CqNNFc6otuAeEwBaW2Oq8HLDibsVuUvxZV22XPOU=";
+    hash = "sha256-JPNlUiSXmvIyNkBSCINNa1liphuJJygsrcXqdxSElRo=";
   };
 
   build-system = [ setuptools ];
