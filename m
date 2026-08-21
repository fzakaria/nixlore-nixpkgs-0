From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.claude-agent-sdk: 0.2.140 -> 0.2.141
Date: Fri, 21 Aug 2026 07:04:34 +0000
Message-ID: <554951.patch.f2d6cf4ffc98@nixpkgs.nixlore.dev>
In-Reply-To: <554951@nixpkgs.nixlore.dev>
References: <554951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554951/commits/f2d6cf4ffc988fbdb5d3e25c1e7752a2b7360469
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.140...v0.2.141

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.141/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index da4863fccfa4..b83f49667a79 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.140";
+  version = "0.2.141";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/7jY1/vgCx8kQS4dV0vnPAOttA+s5I3vE/COaj7S78s=";
+    hash = "sha256-1McX6FTV0JsoEjIIPB6zivX8fNKmuZ+PmSL2DPzKULY=";
   };
 
   build-system = [ hatchling ];
