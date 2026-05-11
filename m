From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymilvus: 2.6.12 -> 3.0.1.dev0
Date: Mon, 11 May 2026 00:14:11 +0000
Message-ID: <518893.patch.427c52ef90d4@nixpkgs.nixlore.dev>
In-Reply-To: <518893@nixpkgs.nixlore.dev>
References: <518893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518893/commits/427c52ef90d48709088d3f6d2cce0019c7d27b0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymilvus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
index 0f4ccf9a845d..03f4dbefe129 100644
--- a/pkgs/development/python-modules/pymilvus/default.nix
+++ b/pkgs/development/python-modules/pymilvus/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymilvus";
-  version = "2.6.12";
+  version = "3.0.1.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milvus-io";
     repo = "pymilvus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vjXqGb4HYxa5qHpy8AJBO2G8s8AndJs+zGvxbfvwObY=";
+    hash = "sha256-4JfuQKe8OYwRP2KgU+4CyM3fhyetVG6qJ5URGt0EuNI=";
   };
 
   build-system = [
