From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttp-templates: 0.6.21 -> 0.6.22
Date: Sat, 28 Nov 2026 09:17:49 +0000
Message-ID: <594518.patch.d0d10a08d11b@nixpkgs.nixlore.dev>
In-Reply-To: <594518@nixpkgs.nixlore.dev>
References: <594518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594518/commits/d0d10a08d11b740bc40a5fdf8ce04e89ab66029b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmulyalin/ttp_templates/compare/0.6.21...0.6.22

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.6.22
---
 pkgs/development/python-modules/ttp-templates/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index 36ee6eed57ce..637fd7fa3b8e 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ttp-templates";
-  version = "0.6.21";
+  version = "0.6.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
     tag = finalAttrs.version;
-    hash = "sha256-Vd38hOVMPvppLOcDV0FFnyOkfMyTovWUblP74WkzZps=";
+    hash = "sha256-fxeH/O4ujDUabwK2oyBUEjKxCY/jNTUJ799zZcS5Yjc=";
   };
 
   build-system = [ poetry-core ];
