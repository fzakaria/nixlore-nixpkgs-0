From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-fireworks: relax dependency on openai
Date: Fri, 04 Dec 2026 19:35:12 +0000
Message-ID: <597622.patch.d2e3ff15c035@nixpkgs.nixlore.dev>
In-Reply-To: <597622@nixpkgs.nixlore.dev>
References: <597622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597622/commits/d2e3ff15c0355079c8baa73aa5fbe497ce22e1d1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream pins openai to latest at time of release and openai is on a fast rolling release.
---
 pkgs/development/python-modules/langchain-fireworks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 05d6d34b44df..11249a9b0422 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "fireworks-ai"
     "langchain-core"
+    "openai"
   ];
 
   nativeCheckInputs = [
