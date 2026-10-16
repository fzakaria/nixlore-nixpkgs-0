From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/37] python3Packages.aionanoleaf2: 1.0.4 -> 1.2.0
Date: Fri, 16 Oct 2026 21:01:48 +0000
Message-ID: <574983.patch.d49181478f8a@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/d49181478f8a71ee3caf3742b37039765b2536ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/loebi-ch/aionanoleaf2/compare/v1.0.4...v1.2.0

Changelog: https://github.com/loebi-ch/aionanoleaf2/releases/tag/v1.2.0
---
 pkgs/development/python-modules/aionanoleaf2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionanoleaf2/default.nix b/pkgs/development/python-modules/aionanoleaf2/default.nix
index 12fc9bf1228c..4cea6b47d985 100644
--- a/pkgs/development/python-modules/aionanoleaf2/default.nix
+++ b/pkgs/development/python-modules/aionanoleaf2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aionanoleaf2";
-  version = "1.0.4";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "loebi-ch";
     repo = "aionanoleaf2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K2pGJe+oEmvQoKZZMFtTeVujm6xu2NPpBIDNzzH6u34=";
+    hash = "sha256-+t7CqNNFc6otuAeEwBaW2Oq8HLDibsVuUvxZV22XPOU=";
   };
 
   build-system = [ setuptools ];
