From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.airgradient: 0.9.2 -> 0.10.0
Date: Sat, 15 Aug 2026 09:39:56 +0000
Message-ID: <552926.patch.0e47923d046f@nixpkgs.nixlore.dev>
In-Reply-To: <552926@nixpkgs.nixlore.dev>
References: <552926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552926/commits/0e47923d046f3158c23d1eee918fa5f9f0f61e7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/airgradienthq/python-airgradient/compare/v0.9.2...v0.10.0

Changelog: https://github.com/airgradienthq/python-airgradient/releases/tag/v0.10.0
---
 pkgs/development/python-modules/airgradient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airgradient/default.nix b/pkgs/development/python-modules/airgradient/default.nix
index c671ac7aeedd..ab4c912ac7ee 100644
--- a/pkgs/development/python-modules/airgradient/default.nix
+++ b/pkgs/development/python-modules/airgradient/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "airgradient";
-  version = "0.9.2";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "airgradienthq";
     repo = "python-airgradient";
     tag = "v${version}";
-    hash = "sha256-llhdLqVueATKCb4wyPYjnsdOpbbE2BnUU0PH0jwHPMU=";
+    hash = "sha256-OlCCImVvoDqOA/LiSShCXwQACHw5Hmwc10BXaMz1DD8=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
