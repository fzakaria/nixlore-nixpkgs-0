From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.claude-agent-sdk: 0.2.168 -> 0.2.174
Date: Sun, 25 Oct 2026 08:47:38 +0000
Message-ID: <578684.patch.87fa2bf495ac@nixpkgs.nixlore.dev>
In-Reply-To: <578684@nixpkgs.nixlore.dev>
References: <578684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578684/commits/87fa2bf495ac085d952bba6c7b6aedc0a6258a6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.168...v0.2.174

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.174/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index 378abe0b6da6..68b1d9e43abe 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.168";
+  version = "0.2.174";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YIBp9B2Jr7ayx0o4zSO/PcNFeiI9t5yCbcxScMPO9bU=";
+    hash = "sha256-i7umxWyaf3iqB6wCs6stasp/RMKRL/fwJyoNz5r+Hl0=";
   };
 
   build-system = [ hatchling ];
