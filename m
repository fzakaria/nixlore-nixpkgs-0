From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-fireworks: 1.7.3 -> 1.8.0
Date: Sun, 29 Nov 2026 13:18:58 +0000
Message-ID: <595033.patch.cfb4751a249b@nixpkgs.nixlore.dev>
In-Reply-To: <595033@nixpkgs.nixlore.dev>
References: <595033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595033/commits/cfb4751a249bbb02a9deb0a4279fc2ca207b1a65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-fireworks/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index cc7e0610a3df..05d6d34b44df 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-fireworks";
-  version = "1.7.3";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${finalAttrs.version}";
-    hash = "sha256-ylAEmkwQ89xFhDyBnGrKJoYAhiZydQgJD3iVpadsOWU=";
+    hash = "sha256-HdvLQHazyvh9E0EGnX6GPAVFTiW6FDpsRQO7fTqc3ZE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/fireworks";
