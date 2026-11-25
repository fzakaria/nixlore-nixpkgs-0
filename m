From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-aws: 1.9.3 -> 1.10.0
Date: Wed, 25 Nov 2026 17:08:24 +0000
Message-ID: <593167.patch.2d11f092ae50@nixpkgs.nixlore.dev>
In-Reply-To: <593167@nixpkgs.nixlore.dev>
References: <593167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593167/commits/2d11f092ae503695575b92d72358be0d275366cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-aws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 25435ff8ab09..295fc2d82c54 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-aws";
-  version = "1.9.3";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-aws";
     tag = "langchain-aws==${finalAttrs.version}";
-    hash = "sha256-q/tQ7ShizOoSV1x/ophs/rtlzamwqR30tWLElhMWEPc=";
+    hash = "sha256-Zrjl+u4l4C2EIjA6jYjo3CpvnR9/tlVU9b+OZBfEwas=";
   };
 
   postPatch = ''
