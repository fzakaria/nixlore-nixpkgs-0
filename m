From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.fing-agent-api: 1.0.3 -> 1.1.0
Date: Thu, 19 Mar 2026 19:40:01 +0000
Message-ID: <501400.patch.911218a83d9c@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400/commits/911218a83d9c0252958ff7aef2ff27656815b974
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fingltd/fing-agent-pyapi/compare/1.0.3...1.1.0

Changelog: https://github.com/fingltd/fing-agent-pyapi/releases/tag/1.1.0
---
 pkgs/development/python-modules/fing-agent-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fing-agent-api/default.nix b/pkgs/development/python-modules/fing-agent-api/default.nix
index 87f76998a570..6d9bb00e5f89 100644
--- a/pkgs/development/python-modules/fing-agent-api/default.nix
+++ b/pkgs/development/python-modules/fing-agent-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fing-agent-api";
-  version = "1.0.3";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fingltd";
     repo = "fing-agent-pyapi";
     tag = finalAttrs.version;
-    hash = "sha256-tkFTkWYvWw/x2k+jT6lu/Takacm6aDX4hn8thnGZf5g=";
+    hash = "sha256-RUV6/iSA82/aQoWfsp/3iPnqwJ4xjMbO/NR/ut4qORU=";
   };
 
   build-system = [ setuptools ];
