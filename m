From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.147 -> 0.2.148
Date: Sat, 29 Aug 2026 10:44:49 +0000
Message-ID: <557662.patch.041511bbc654@nixpkgs.nixlore.dev>
In-Reply-To: <557662@nixpkgs.nixlore.dev>
References: <557662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557662/commits/041511bbc6549b0a422a03872d953af9ce20238e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.147...v0.2.148

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.148/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index 01de23ded074..60f5d97d97a5 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.147";
+  version = "0.2.148";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rb0FQuD5ErlB3di4ZLHnZ/oQC5LUymA8W2rQDdmNjMc=";
+    hash = "sha256-DhLCpmMUF1AkAPQR6FVfkcRJgJGF2SjyB0zulWdxmXI=";
   };
 
   build-system = [ hatchling ];
