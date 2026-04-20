From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-ollama: 0.15.1 -> 0.16.0
Date: Mon, 20 Apr 2026 17:45:00 +0000
Message-ID: <511810.patch.fb340fed9aa5@nixpkgs.nixlore.dev>
In-Reply-To: <511810@nixpkgs.nixlore.dev>
References: <511810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511810/commits/fb340fed9aa5da1aa36c485a83e3d64eb2bd4943
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/taketwo/llm-ollama/compare/0.15.1...0.16.0
Changelog: https://github.com/taketwo/llm-ollama/releases/tag/0.16.0
---
 pkgs/development/python-modules/llm-ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index f9ea4c7feec2..1ac0fa8379c5 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "llm-ollama";
-  version = "0.15.1";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "taketwo";
     repo = "llm-ollama";
     tag = version;
-    hash = "sha256-iSLLFC+kYcKq6VOYspkgUyTobU6qUs7FxoAXBmm8H44=";
+    hash = "sha256-EzZHkFuqkpd/rtQI1dV/wl8KZWblgWnwUl4vP3y9D8M=";
   };
 
   build-system = [ setuptools ];
