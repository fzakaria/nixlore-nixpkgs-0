From: "Jakuzure" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: 9.2.0389 -> 9.2.0500
Date: Tue, 19 May 2026 11:09:10 +0000
Message-ID: <521900.patch.bfdfedbc4d92@nixpkgs.nixlore.dev>
In-Reply-To: <521900@nixpkgs.nixlore.dev>
References: <521900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521900/commits/bfdfedbc4d9272781387bfb541d59aabd11eb7e7
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 05ac73b9f13e..0359f9dd432c 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.0389";
+  version = "9.2.0500";
 
   outputs = [
     "out"
@@ -15,7 +15,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-shhdJn1bPJ/68a54UZMn1fla7P4tjVUN4DGLbx3ohOg=";
+    hash = "sha256-RKsH+3hPiDvfqJM76b1MVN43Wjybol9FvblxQX31txQ=";
   };
 
   enableParallelBuilding = true;
