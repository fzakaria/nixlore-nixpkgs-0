From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gguf: 9967 -> 10069
Date: Mon, 20 Jul 2026 08:20:45 +0000
Message-ID: <543759.patch.953ed149405d@nixpkgs.nixlore.dev>
In-Reply-To: <543759@nixpkgs.nixlore.dev>
References: <543759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543759/commits/953ed149405d724fbfabb7380a12bd9b38bc145d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index de939ee1ad7c..64ebaa874dad 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gguf";
-  version = "9967";
+  version = "10069";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-HgptebnnT3xOU26/UJCqQ6FSrhcoybju7SKUy4pLOKA=";
+    hash = "sha256-mjHeImLxneKvBIAMEM+0sB7syy1408sX1GuWfVC5D6E=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/gguf-py";
