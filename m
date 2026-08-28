From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pybravia: 0.5.1 -> 0.5.3
Date: Fri, 28 Aug 2026 15:00:08 +0000
Message-ID: <557421.patch.8e5d07961060@nixpkgs.nixlore.dev>
In-Reply-To: <557421@nixpkgs.nixlore.dev>
References: <557421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557421/commits/8e5d07961060fae13d30848644b1269924248734
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Drafteed/pybravia/compare/v0.5.1...v0.5.3

Changelog: https://github.com/Drafteed/pybravia/releases/tag/v0.5.3
---
 pkgs/development/python-modules/pybravia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybravia/default.nix b/pkgs/development/python-modules/pybravia/default.nix
index 453fe2b40037..3ef08a7e0ce3 100644
--- a/pkgs/development/python-modules/pybravia/default.nix
+++ b/pkgs/development/python-modules/pybravia/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pybravia";
-  version = "0.5.1";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Drafteed";
     repo = "pybravia";
     tag = "v${version}";
-    hash = "sha256-Wx+YEEVZB0aGhgaQiC04GKwTY4yV0wj86b/8EJBs5yc=";
+    hash = "sha256-dHc1jmwmLRXpxxIKPMyscDtyWB/UU8xyL7Uv4ioi2TY=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
