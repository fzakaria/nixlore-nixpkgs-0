From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-protocol: 0.0.19 -> 0.0.20
Date: Thu, 22 Oct 2026 16:27:11 +0000
Message-ID: <577441.patch.abff735d4fa8@nixpkgs.nixlore.dev>
In-Reply-To: <577441@nixpkgs.nixlore.dev>
References: <577441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577441/commits/abff735d4fa819234e9c82803387c847e7a6fe40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-protocol/default.nix b/pkgs/development/python-modules/langchain-protocol/default.nix
index c952473f1b96..4ee75b521a1a 100644
--- a/pkgs/development/python-modules/langchain-protocol/default.nix
+++ b/pkgs/development/python-modules/langchain-protocol/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-protocol";
-  version = "0.0.19";
+  version = "0.0.20";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "agent-protocol";
     tag = "langchain-protocol==${finalAttrs.version}";
-    hash = "sha256-RiTuadwE3IMhlsFzEZkVlIKMU8/c9uTTDWrXpptriGI=";
+    hash = "sha256-7NGpgDIgD2nOqCQHvYTZYwfJWrlIev8p18KZdg1qTkM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/streaming/py";
