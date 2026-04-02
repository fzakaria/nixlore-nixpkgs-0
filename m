From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weaviate-client: pythonRelaxDeps on protobuf to fix build
Date: Thu, 02 Apr 2026 06:40:46 +0000
Message-ID: <505915.patch.c4f884a0ee35@nixpkgs.nixlore.dev>
In-Reply-To: <505915@nixpkgs.nixlore.dev>
References: <505915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505915/commits/c4f884a0ee359950a2ed2d5966a943d0784e8dd1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bb3ec813a657e7662abde5672189d19fbebf980)
---
 pkgs/development/python-modules/weaviate-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 7ffff66503d8..d798973020f3 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
     "httpx"
     "validators"
     "authlib"
+    "protobuf"
   ];
 
   build-system = [ setuptools-scm ];
