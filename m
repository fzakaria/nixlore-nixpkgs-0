From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.python-hotspring: 3.1.0 -> 5.0.2
Date: Thu, 03 Dec 2026 01:25:44 +0000
Message-ID: <596878.patch.89bc9985b237@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/89bc9985b237e4e71a1541c81cb5e293cc59dae8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Moustachauve/python-hotspring/compare/v3.1.0...v5.0.2

Changelog: https://github.com/Moustachauve/python-hotspring/releases/tag/v5.0.2
---
 pkgs/development/python-modules/python-hotspring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-hotspring/default.nix b/pkgs/development/python-modules/python-hotspring/default.nix
index d3134284acaf..c7a95947fa55 100644
--- a/pkgs/development/python-modules/python-hotspring/default.nix
+++ b/pkgs/development/python-modules/python-hotspring/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-hotspring";
-  version = "3.1.0";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Moustachauve";
     repo = "python-hotspring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nxNoP14fb/kh9IysFUA9kJFLeeryQJiiivmzRezl01Q=";
+    hash = "sha256-fMVy7lBL7Rz0jTn1O3L92cdvVReIjs77Et6fzMlzwYs=";
   };
 
   build-system = [ poetry-core ];
