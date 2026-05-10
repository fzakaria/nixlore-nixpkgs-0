From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-sdk: 0.3.13 -> 0.3.14
Date: Sun, 10 May 2026 01:40:49 +0000
Message-ID: <518551.patch.3a12b8332840@nixpkgs.nixlore.dev>
In-Reply-To: <518551@nixpkgs.nixlore.dev>
References: <518551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518551/commits/3a12b8332840273f81fde6e8d1ee4561baadd5b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index 22d1912f6d43..690ae9651cd0 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-sdk";
-  version = "0.3.13";
+  version = "0.3.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "sdk==${finalAttrs.version}";
-    hash = "sha256-pu2/iITwXJ1PdFJKu0g5cOqPukKURSITCpgCIxERRsw=";
+    hash = "sha256-9jiF9ssW8YCz68GSzXLCdLDac1vELmFh97pm6qiPQJw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/sdk-py";
