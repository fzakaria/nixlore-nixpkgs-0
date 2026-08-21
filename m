From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.claude-agent-sdk: 0.2.141 -> 0.2.143
Date: Fri, 21 Aug 2026 07:04:35 +0000
Message-ID: <554951.patch.5b1a630cf558@nixpkgs.nixlore.dev>
In-Reply-To: <554951@nixpkgs.nixlore.dev>
References: <554951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554951/commits/5b1a630cf55841d7a78cfaba6b33179d2d5b461c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.141...v0.2.143

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.143/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index b83f49667a79..332f44ac8482 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.141";
+  version = "0.2.143";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1McX6FTV0JsoEjIIPB6zivX8fNKmuZ+PmSL2DPzKULY=";
+    hash = "sha256-e3tRDJFm+wLx0rzz3VyOBgmLSu9Ng5JGFapx9UDpjQY=";
   };
 
   build-system = [ hatchling ];
