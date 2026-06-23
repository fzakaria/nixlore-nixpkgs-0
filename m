From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.openai-agents: 0.6.9 -> 0.17.4
Date: Tue, 23 Jun 2026 20:20:58 +0000
Message-ID: <534727.patch.9f1b2fc06f84@nixpkgs.nixlore.dev>
In-Reply-To: <534727@nixpkgs.nixlore.dev>
References: <534727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534727/commits/9f1b2fc06f84bd275f04517a5d952e1abe333a2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openai/openai-agents-python/releases/tag/0.17.4
---
 pkgs/development/python-modules/openai-agents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index c09e4bb7db4f..33492b288a19 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "openai-agents";
-  version = "0.6.9";
+  version = "0.17.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "openai_agents";
-    hash = "sha256-5VYjgntKGxHWbsAIS9K56ixtYPIz4EVHgDr0M5Z+L9s=";
+    hash = "sha256-avmv1LQN4jSTyasoXCjNTo/QiCQK9uluLe5FgmrVaP0=";
   };
 
   build-system = [
