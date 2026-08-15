From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-google-genai: 4.3.2 -> 4.3.4
Date: Sat, 15 Aug 2026 03:21:02 +0000
Message-ID: <552867.patch.64bb4c1ddeab@nixpkgs.nixlore.dev>
In-Reply-To: <552867@nixpkgs.nixlore.dev>
References: <552867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552867/commits/64bb4c1ddeabc2079615eaf9e0327d7107e9a3fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index e72567cebdaa..39b88463fd19 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-google-genai";
-  version = "4.3.2";
+  version = "4.3.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langchain-google";
     tag = "libs/genai/v${finalAttrs.version}";
-    hash = "sha256-6RI1LNbjwqr+ZUkPPhbscCTBw+szY9SOiyxsAOeviwI=";
+    hash = "sha256-w0N9xRvBWaWpOH+i3Oz+3TnBxt+jibqDNtfP6LY4Aeg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/genai";
