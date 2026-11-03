From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] angr-management: 10.0.4 -> 10.0.5
Date: Tue, 03 Nov 2026 19:02:01 +0000
Message-ID: <582795.patch.357bdac76d33@nixpkgs.nixlore.dev>
In-Reply-To: <582795@nixpkgs.nixlore.dev>
References: <582795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582795/commits/357bdac76d33bec56ac964671d617d0cb7d1f314
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/angr/angr-management/releases/tag/v10.0.5

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/an/angr-management/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 34082b9986f5..5a54a7bb477f 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -12,14 +12,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "angr-management";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.4";
+  version = "10.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jK1ctIiLHUbZZs5A9lWF2Jsl8y91LrB4RAK2NAsQSHM=";
+    hash = "sha256-ST9vkSM8I3TbnmVpC1naB9S+5jZSxkU7GCKoVdKaPgM=";
   };
 
   pythonRelaxDeps = [
