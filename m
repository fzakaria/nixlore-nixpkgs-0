From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.crewai: 0.175.0 -> 0.186.1
Date: Tue, 26 Aug 2025 22:14:09 +0000
Message-ID: <437307.patch.f68891f1c059@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307/commits/f68891f1c05930ef02b561c9ac93bce34dc3c1e2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/crewAIInc/crewAI/compare/0.175.0...0.186.1

Changelog: https://github.com/crewAIInc/crewAI/releases/tag/0.186.1
---
 pkgs/development/python-modules/crewai/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 2ea81b677222..2a33fd45a1be 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage rec {
   pname = "crewai";
-  version = "0.175.0";
+  version = "0.186.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = version;
-    hash = "sha256-F1hw8MTQDA6eW9Rw+MdV3hJHiTuj1SHwu2c39KirPnI=";
+    hash = "sha256-rSVIbRATMq0cfMdgR/+/tNjij0Sk/ErWipy0m8hKvr4=";
   };
 
   build-system = [ hatchling ];
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     "chromadb"
     "json-repair"
     "litellm"
+    "onnxruntime"
     "portalocker"
     "pyvis"
   ];
