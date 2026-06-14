From: "Chloe A" <chloe@sapphic.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xandikos: 0.4.0 -> 0.4.2
Date: Sun, 14 Jun 2026 15:53:01 +0000
Message-ID: <531702.patch.243695ad141f@nixpkgs.nixlore.dev>
In-Reply-To: <531702@nixpkgs.nixlore.dev>
References: <531702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531702/commits/243695ad141f254b969a46c4ac823f4790ac5800
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xandikos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
index d04f54d121cc..d323f80d70a7 100644
--- a/pkgs/by-name/xa/xandikos/package.nix
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xandikos";
-  version = "0.4.0";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "xandikos";
     tag = "v${version}";
-    hash = "sha256-lVxbqgxBhHJHxG3QozX9xvCZAOPSa85ATSE88i3zayA=";
+    hash = "sha256-nK+od6mJRj6I6qFhQmwwf6x+0kfC07VRVNKY6fkbNjc=";
   };
 
   build-system = with python3Packages; [
