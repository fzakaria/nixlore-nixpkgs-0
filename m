From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.telnetlib3: 5.0.1 -> 5.0.2
Date: Fri, 13 Nov 2026 23:19:27 +0000
Message-ID: <587887.patch.0c596c9a7836@nixpkgs.nixlore.dev>
In-Reply-To: <587887@nixpkgs.nixlore.dev>
References: <587887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587887/commits/0c596c9a7836938cdbe68a24ac75cd99dfe85476
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jquast/telnetlib3/compare/5.0.1...5.0.2

Changelog: https://github.com/jquast/telnetlib3/blob/5.0.2/docs/history.rst
---
 pkgs/development/python-modules/telnetlib3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/telnetlib3/default.nix b/pkgs/development/python-modules/telnetlib3/default.nix
index bc8086eea3a1..ac7fa5538245 100644
--- a/pkgs/development/python-modules/telnetlib3/default.nix
+++ b/pkgs/development/python-modules/telnetlib3/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "telnetlib3";
-  version = "5.0.1";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jquast";
     repo = "telnetlib3";
     tag = finalAttrs.version;
-    hash = "sha256-l7tu68mCAOikD9G1OY9c6RvYC155+bBdHt5VbVIe97s=";
+    hash = "sha256-jxpQcTm+lkMEs4D76/Rf5r6tFnTACHdI61GGTR70kZk=";
   };
 
   build-system = [ hatchling ];
