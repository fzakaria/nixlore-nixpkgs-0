From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-ollama: 0.19.1 -> 0.20.0
Date: Tue, 17 Nov 2026 10:36:24 +0000
Message-ID: <589453.patch.4206d4b78009@nixpkgs.nixlore.dev>
In-Reply-To: <589453@nixpkgs.nixlore.dev>
References: <589453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589453/commits/4206d4b78009875e5ca1038eba4c8a092e6d9d56
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/taketwo/llm-ollama/compare/0.19.1...0.20.0
Changelog: https://github.com/taketwo/llm-ollama/releases/tag/0.20.0
---
 pkgs/development/python-modules/llm-ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index 1f9f7bcadb8a..ff5e420c66cc 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "llm-ollama";
-  version = "0.19.1";
+  version = "0.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "taketwo";
     repo = "llm-ollama";
     tag = version;
-    hash = "sha256-/5Eo0TCxEKywaKrT12CXfUpzgD1qohEA/7KI77pOAxA=";
+    hash = "sha256-iwq2D3UzW+DGBg2q+CXB3RY0vbw+DfljC+QxgZtTBto=";
   };
 
   build-system = [ setuptools ];
