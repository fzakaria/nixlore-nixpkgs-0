From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langsmith: repo moved to langsmith-ai/langsmith-python
Date: Sat, 14 Nov 2026 19:44:02 +0000
Message-ID: <588314.patch.acb419996d95@nixpkgs.nixlore.dev>
In-Reply-To: <588314@nixpkgs.nixlore.dev>
References: <588314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588314/commits/acb419996d9544e7f2e2919596b6f871e8aa07e3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 01c34f11c11f..d2e7d5d54d10 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
-    repo = "langsmith-sdk";
+    repo = "langsmith-python";
     tag = "v${finalAttrs.version}";
     hash = "sha256-e5+lttn90eBL4xkvxN9oH3aPp1wRBfy5Q0pS8LDCiq8=";
   };
@@ -158,8 +158,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Client library to connect to the LangSmith LLM Tracing and Evaluation Platform";
-    homepage = "https://github.com/langchain-ai/langsmith-sdk";
-    changelog = "https://github.com/langchain-ai/langsmith-sdk/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/langchain-ai/langsmith-python";
+    changelog = "https://github.com/langchain-ai/langsmith-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium
