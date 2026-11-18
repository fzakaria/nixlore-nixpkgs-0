From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/41] python3Packages.langchain-huggingface: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:15 +0000
Message-ID: <590152.patch.94f0478090ad@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/94f0478090ad84590e232a1797a2fd3e91955f83
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-huggingface/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index 80e5eb053ab6..7f4f79c35818 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     # Upper bound dropped upstream: https://github.com/langchain-ai/langchain/pull/41407
     "huggingface-hub"
+    "langchain-core"
   ];
   dependencies = [
     huggingface-hub
