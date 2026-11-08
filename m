From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-cli: 0.4.40 -> 0.4.42
Date: Sun, 08 Nov 2026 08:46:33 +0000
Message-ID: <584863.patch.b7f96c1a90a6@nixpkgs.nixlore.dev>
In-Reply-To: <584863@nixpkgs.nixlore.dev>
References: <584863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584863/commits/b7f96c1a90a65f4ced02344d9eb6ad2d21667dec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index 5f6ea601b866..05a71a0e466e 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-cli";
-  version = "0.4.40";
+  version = "0.4.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "cli==${finalAttrs.version}";
-    hash = "sha256-dg2arVyfyL19ob/2KF1aroPKeLtmNDgQ7CEI5znq+uw=";
+    hash = "sha256-9NV17PJVinQVMIjvpb1R/8XZltcrOqXHK5iOZVX0ZDA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/cli";
