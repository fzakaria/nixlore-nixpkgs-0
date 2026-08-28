From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitogen: 0.3.51 -> 0.3.52
Date: Fri, 28 Aug 2026 15:00:59 +0000
Message-ID: <557425.patch.2630b90b1adf@nixpkgs.nixlore.dev>
In-Reply-To: <557425@nixpkgs.nixlore.dev>
References: <557425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557425/commits/2630b90b1adf9821685f599513b2d28d54224ebf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mitogen-hq/mitogen/compare/v0.3.51...v0.3.52

Changelog: https://github.com/mitogen-hq/mitogen/blob/v0.3.52/docs/changelog.rst
---
 pkgs/development/python-modules/mitogen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitogen/default.nix b/pkgs/development/python-modules/mitogen/default.nix
index 453980bda69f..04c8819d41ad 100644
--- a/pkgs/development/python-modules/mitogen/default.nix
+++ b/pkgs/development/python-modules/mitogen/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitogen";
-  version = "0.3.51";
+  version = "0.3.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitogen-hq";
     repo = "mitogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IjU8JwXhq/2A46K7ta8TbLTK60F1enkK3YWEWCWDdx0=";
+    hash = "sha256-PSSHpNgUfxXyHrF962EsPyei3hlDj15/DEHLFdVr+eQ=";
   };
 
   build-system = [ setuptools ];
