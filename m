From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-hcli: 0.29.0 -> 0.29.1
Date: Tue, 08 Dec 2026 08:14:13 +0000
Message-ID: <599114.patch.264bc0d31bd7@nixpkgs.nixlore.dev>
In-Reply-To: <599114@nixpkgs.nixlore.dev>
References: <599114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599114/commits/264bc0d31bd7645a4f10b77c542a390131a0e377
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HexRaysSA/ida-hcli/compare/v0.29.0...v0.29.1

Changelog: https://github.com/HexRaysSA/ida-hcli/blob/refs/tags/v0.29.1/CHANGELOG.md
---
 pkgs/development/python-modules/ida-hcli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-hcli/default.nix b/pkgs/development/python-modules/ida-hcli/default.nix
index a1c8f22de9c3..80893406f9df 100644
--- a/pkgs/development/python-modules/ida-hcli/default.nix
+++ b/pkgs/development/python-modules/ida-hcli/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-hcli";
-  version = "0.29.0";
+  version = "0.29.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HexRaysSA";
     repo = "ida-hcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u4AG1yA9Xc7VP7t0ye1zugQ13NYovVaoAjuQyoQxNvk=";
+    hash = "sha256-XeXXhRpe23ewZMzxjCEUz0hQ9UFXRlaMBoutE/tjea8=";
   };
 
   postPatch = ''
