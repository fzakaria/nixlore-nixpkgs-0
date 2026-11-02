From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.174 -> 0.2.176
Date: Mon, 02 Nov 2026 12:04:13 +0000
Message-ID: <582204.patch.ab4a239ec268@nixpkgs.nixlore.dev>
In-Reply-To: <582204@nixpkgs.nixlore.dev>
References: <582204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582204/commits/ab4a239ec2681e38b93db2d0641ae56282e0d566
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.174...v0.2.176

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.176/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index 68b1d9e43abe..5789279023c3 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.174";
+  version = "0.2.176";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i7umxWyaf3iqB6wCs6stasp/RMKRL/fwJyoNz5r+Hl0=";
+    hash = "sha256-rOaat2IX4C041kOIBEnb+5CA6kjYgIuMCVYZU6MiI1U=";
   };
 
   build-system = [ hatchling ];
