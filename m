From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.176 -> 0.2.178
Date: Thu, 05 Nov 2026 00:41:32 +0000
Message-ID: <583399.patch.594d1bc0b91a@nixpkgs.nixlore.dev>
In-Reply-To: <583399@nixpkgs.nixlore.dev>
References: <583399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583399/commits/594d1bc0b91afef8fecac109cea073dff589121f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.176...v0.2.178

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.178/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index 5789279023c3..a3243d7a577a 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.176";
+  version = "0.2.178";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rOaat2IX4C041kOIBEnb+5CA6kjYgIuMCVYZU6MiI1U=";
+    hash = "sha256-psg8XCDHIABcE0s5Hfqin3va+Lrolmve+6m/aL1Z2w8=";
   };
 
   build-system = [ hatchling ];
