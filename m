From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cpp-python: 0.3.36 -> 0.3.37
Date: Sun, 22 Nov 2026 00:40:39 +0000
Message-ID: <591532.patch.3dbf49847566@nixpkgs.nixlore.dev>
In-Reply-To: <591532@nixpkgs.nixlore.dev>
References: <591532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591532/commits/3dbf49847566b3539992f5a7a7f3f2499568ac94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index fc1f654865fa..f9acaba16d0c 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -36,14 +36,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "llama-cpp-python";
-  version = "0.3.36";
+  version = "0.3.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abetlen";
     repo = "llama-cpp-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OYmCvd3hvdc7JjmfD5Nxp8l1xFk0vNI7HZsYUBfsnzI=";
+    hash = "sha256-bc86MT/5fwpX/sSVyZ0oA0SMDEikvTCgacnj0Bm+UAE=";
     fetchSubmodules = true;
   };
 
