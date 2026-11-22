From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-readers-docling: 0.5.0 -> 0.6.0
Date: Sun, 22 Nov 2026 08:21:00 +0000
Message-ID: <591638.patch.93a897f70f87@nixpkgs.nixlore.dev>
In-Reply-To: <591638@nixpkgs.nixlore.dev>
References: <591638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591638/commits/93a897f70f875f05c37eded55e3a091271ffe47a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-docling/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-docling/default.nix b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
index 46828de68d08..ae2c77329ab2 100644
--- a/pkgs/development/python-modules/llama-index-readers-docling/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-readers-docling";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_docling";
     inherit (finalAttrs) version;
-    hash = "sha256-Dlk1ccFQGdvTYWeu6Lhr+vpPHHSHGosTOeW3NF9CQ7o=";
+    hash = "sha256-J0jHXXZrB8XMCdDWUyMQGXOvMUyCuCBwkOVxq8LxRZY=";
   };
 
   build-system = [ hatchling ];
