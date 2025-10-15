From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] python312Packages.langchain-openai: 0.3.28 -> 0.3.35
Date: Wed, 15 Oct 2025 18:28:45 +0000
Message-ID: <452333.patch.ceb61fb56a01@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/ceb61fb56a012e0dd789dd20c7f9f59eb9534e6b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-openai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 43b3e238e1ae..6004409a4bf0 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "0.3.28";
+  version = "0.3.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-HpAdCHxmfGJcqXArvtlYagNuEBGBjrbICIwh9nI0qMQ=";
+    hash = "sha256-pPourcms515ncBlaq05Nd+0JpZLKSaPcKJB6yDRTcxM=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
