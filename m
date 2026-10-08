From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.163 -> 0.2.164
Date: Thu, 08 Oct 2026 12:33:12 +0000
Message-ID: <571704.patch.4402d193ac6e@nixpkgs.nixlore.dev>
In-Reply-To: <571704@nixpkgs.nixlore.dev>
References: <571704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571704/commits/4402d193ac6eee5993206f9fd3c21d0c410767d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.163...v0.2.164

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.164/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index fbae3b45e47c..115ec47d364b 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.163";
+  version = "0.2.164";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QG6y0/VGhyqBMiBarGfHxwF61qieDhzveQtA3cNWPok=";
+    hash = "sha256-1lY2Fmu4dPdNIX+ApkQA7Zvnsa0EusmfwpJ5g7De/5E=";
   };
 
   build-system = [ hatchling ];
