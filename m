From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/41] python3Packages.langchain-aws: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:13 +0000
Message-ID: <590152.patch.36dc58be45f9@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/36dc58be45f9b8d62c86bf2fb48023f88a26d817
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-aws/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index a556600b283f..25435ff8ab09 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     # Boto3 spec has outstripped the version requirement
     "boto3"
+    "langchain-core"
   ];
 
   optional-dependencies = {
