From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aistudio-sdk: 0.3.8 -> 0.3.9
Date: Tue, 28 Jul 2026 06:02:38 +0000
Message-ID: <546558.patch.92734a593272@nixpkgs.nixlore.dev>
In-Reply-To: <546558@nixpkgs.nixlore.dev>
References: <546558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546558/commits/92734a593272ce120feceeac01d23259d03be281
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aistudio-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aistudio-sdk/default.nix b/pkgs/development/python-modules/aistudio-sdk/default.nix
index 0afe06b3f4fb..f55cee86c74c 100644
--- a/pkgs/development/python-modules/aistudio-sdk/default.nix
+++ b/pkgs/development/python-modules/aistudio-sdk/default.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  version = "0.3.8";
+  version = "0.3.9";
 
   format = "wheel";
 in
@@ -25,7 +25,7 @@ buildPythonPackage {
     inherit version format;
     dist = "py3";
     python = "py3";
-    hash = "sha256-v8lq9yQ6wu4zAwFISapAKHF8zlr6Yir4z+Oh1E0ZQdY=";
+    hash = "sha256-QWIdBS3belhkNDinylQfWO8KuUoqzf/wpx24G/aNwCc=";
   };
 
   dependencies = [
