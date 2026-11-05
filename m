From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttp-templates: 0.6.18 -> 0.6.21
Date: Thu, 05 Nov 2026 00:44:28 +0000
Message-ID: <583404.patch.53eac5e2eecb@nixpkgs.nixlore.dev>
In-Reply-To: <583404@nixpkgs.nixlore.dev>
References: <583404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583404/commits/53eac5e2eecb479f4430326071807f73751d4701
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmulyalin/ttp_templates/compare/0.6.18...0.6.21

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.6.21
---
 pkgs/development/python-modules/ttp-templates/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index f636e1995c1d..36ee6eed57ce 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ttp-templates";
-  version = "0.6.18";
+  version = "0.6.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
     tag = finalAttrs.version;
-    hash = "sha256-ADc+NQXKNOn6OjrkZOunXe41totNRvrpRWs/vqVsAnE=";
+    hash = "sha256-Vd38hOVMPvppLOcDV0FFnyOkfMyTovWUblP74WkzZps=";
   };
 
   build-system = [ poetry-core ];
