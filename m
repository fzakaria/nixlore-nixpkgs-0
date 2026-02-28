From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python3Packages.langgraph-store-mongodb: 0.1.1 -> 0.11.0"
Date: Sat, 28 Feb 2026 01:29:47 +0000
Message-ID: <495051.patch.e868ffccbdfa@nixpkgs.nixlore.dev>
In-Reply-To: <495051@nixpkgs.nixlore.dev>
References: <495051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495051/commits/e868ffccbdfa1286304c7cd6695e65af82a0158c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c0a47d26057583443d8e0e698f6731495936874b.
---
 .../python-modules/langgraph-store-mongodb/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
index cda323bee18d..1ec43c58a853 100644
--- a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
+++ b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-store-mongodb";
-  version = "0.11.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
-    tag = "libs/langchain-mongodb/v${version}";
-    hash = "sha256-dO0dASjyNMxnbxZ/ry8lcJxedPdrv6coYiTjOcaT8/0=";
+    tag = "libs/langgraph-store-mongodb/v${version}";
+    hash = "sha256-/dafQK6iy85rMt7FMVb3ssaIop9JjjrwajaHAfBUp7g=";
   };
 
   sourceRoot = "${src.name}/libs/langgraph-store-mongodb";
