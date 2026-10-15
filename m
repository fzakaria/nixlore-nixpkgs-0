From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.165 -> 0.2.167
Date: Thu, 15 Oct 2026 08:09:58 +0000
Message-ID: <574348.patch.6ec4b7caa9f7@nixpkgs.nixlore.dev>
In-Reply-To: <574348@nixpkgs.nixlore.dev>
References: <574348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574348/commits/6ec4b7caa9f7cc0c8439711990ff7def1c107677
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.165...v0.2.167

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.167/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index ecb583a673c3..133b5f3e3d43 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.165";
+  version = "0.2.167";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gjgegztqOBP48phoMu6wYTXvIOAFoN47dtKYWWgbMkc=";
+    hash = "sha256-InUZR5QtYZ1I9v022Szv23PYdJfSXp1+drmN9jP+Bw8=";
   };
 
   build-system = [ hatchling ];
