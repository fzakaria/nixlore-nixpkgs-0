From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttp-templates: 0.6.14 -> 0.6.18
Date: Sat, 24 Oct 2026 19:53:10 +0000
Message-ID: <578476.patch.5d6c7abb7924@nixpkgs.nixlore.dev>
In-Reply-To: <578476@nixpkgs.nixlore.dev>
References: <578476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578476/commits/5d6c7abb7924ee48700a9cd8f0b992d878b385a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmulyalin/ttp_templates/compare/0.6.14...0.6.18

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.6.18
---
 pkgs/development/python-modules/ttp-templates/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index 01c902e862b4..f636e1995c1d 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ttp-templates";
-  version = "0.6.14";
+  version = "0.6.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
     tag = finalAttrs.version;
-    hash = "sha256-KTXUbxmXKTg5Xj5p4pnU3abvBgphaXjI+6NPdIJ3xIY=";
+    hash = "sha256-ADc+NQXKNOn6OjrkZOunXe41totNRvrpRWs/vqVsAnE=";
   };
 
   build-system = [ poetry-core ];
