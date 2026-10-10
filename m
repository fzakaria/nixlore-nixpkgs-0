From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.164 -> 0.2.165
Date: Sat, 10 Oct 2026 08:02:39 +0000
Message-ID: <572381.patch.517602aab194@nixpkgs.nixlore.dev>
In-Reply-To: <572381@nixpkgs.nixlore.dev>
References: <572381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572381/commits/517602aab194e377661ff3151fe21754bd1a4ba9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/claude-agent-sdk-python/compare/v0.2.164...v0.2.165

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.165/CHANGELOG.md
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index 115ec47d364b..ecb583a673c3 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.164";
+  version = "0.2.165";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1lY2Fmu4dPdNIX+ApkQA7Zvnsa0EusmfwpJ5g7De/5E=";
+    hash = "sha256-gjgegztqOBP48phoMu6wYTXvIOAFoN47dtKYWWgbMkc=";
   };
 
   build-system = [ hatchling ];
