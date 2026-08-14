From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] python3Packages.xknx: 3.18.0 -> 3.19.0
Date: Fri, 14 Aug 2026 19:53:17 +0000
Message-ID: <552745.patch.df655b2456e0@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/df655b2456e02cfef5aaaa66f2020b31d5d73305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XKNX/xknx/compare/3.18.0...3.19.0

Changelog: https://github.com/XKNX/xknx/releases/tag/3.19.0
---
 pkgs/development/python-modules/xknx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 4beb113aa212..b9431ff20e51 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xknx";
-  version = "3.18.0";
+  version = "3.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "xknx";
     tag = finalAttrs.version;
-    hash = "sha256-AW7l5uLaaZj86UFRaRa3dPTORkcVqoRypNmgCRswmV8=";
+    hash = "sha256-md9EcVSWwWufFrx/CGlEaLL1EppOw9PUMcny7nMZ8FE=";
   };
 
   build-system = [ setuptools ];
