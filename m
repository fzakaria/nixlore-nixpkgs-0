From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.langchain-fireworks: add requests, remove pydantic
Date: Sat, 11 Jul 2026 19:38:49 +0000
Message-ID: <540836.patch.4b93b2fee2ee@nixpkgs.nixlore.dev>
In-Reply-To: <540836@nixpkgs.nixlore.dev>
References: <540836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540836/commits/4b93b2fee2eef9f7170bbd7eb991ed57cf32ecee
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-fireworks/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 9001b8715766..5ca8179f977c 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -11,7 +11,7 @@
   fireworks-ai,
   langchain-core,
   openai,
-  pydantic,
+  requests,
 
   # tests
   langchain-tests,
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     fireworks-ai
     langchain-core
     openai
-    pydantic
+    requests
   ];
 
   pythonRelaxDeps = [
