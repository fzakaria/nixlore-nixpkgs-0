From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: 3.11.4 -> 3.11.5
Date: Fri, 17 Apr 2026 01:44:57 +0000
Message-ID: <510760.patch.53d0ed958641@nixpkgs.nixlore.dev>
In-Reply-To: <510760@nixpkgs.nixlore.dev>
References: <510760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510760/commits/53d0ed95864161b17bb197efad725e0259dfb820
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 1f272165fe31..4e2160c57c29 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -29,7 +29,7 @@
 }:
 
 let
-  version = "3.11.4";
+  version = "3.11.5";
 
   getArchInfo =
     platform:
@@ -78,7 +78,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-y2F+wB0M5dq6koxGpCs9BExGU7p8tFOIiRqfdf8ip+8=";
+    outputHash = "sha256-QAtOthIE5k6xj2PQ0UM51K5HcAx70jTko20ZYebWSq4=";
 
     buildCommand = ''
       mkdir source
