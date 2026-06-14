From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-checkpoint-sqlite: 3.0.3 -> 3.1.0a1
Date: Sun, 14 Jun 2026 17:32:40 +0000
Message-ID: <531727.patch.0f1434cfe341@nixpkgs.nixlore.dev>
In-Reply-To: <531727@nixpkgs.nixlore.dev>
References: <531727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531727/commits/0f1434cfe34140c2423407458fe1f2b5ff52ab55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-checkpoint-sqlite/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
index fbfe5a9a0f2c..bfd0aed8b05d 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-checkpoint-sqlite";
-  version = "3.0.3";
+  version = "3.1.0a1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpointsqlite==${version}";
-    hash = "sha256-th9LJxaq2Xj6QwPXGL204QTDsnFNBuyjQpLilhcCKUY=";
+    hash = "sha256-4k2Rj2NklWCUHjNWTYtV43p2YPBz24Pf7bSvv4EEU3U=";
   };
 
   sourceRoot = "${src.name}/libs/checkpoint-sqlite";
