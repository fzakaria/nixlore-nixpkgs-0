From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/6]_yaziPlugins.drag:_0-unstable-2026-02-21_=E2=86=92_0?= =?utf-8?q?-unstable-2026-09-08?=
Date: Thu, 10 Sep 2026 10:58:57 +0000
Message-ID: <561884.patch.49f4afea0d1f@nixpkgs.nixlore.dev>
In-Reply-To: <561884@nixpkgs.nixlore.dev>
References: <561884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561884/commits/49f4afea0d1f786e1c2ebcabb346535c66cfdabe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/Joao-Queiroga/drag.yazi/compare/3dff129c52b30d8c08015e6f4ef8f2c07b299d4b...5f6b284245086010f92403536409a6249f73f1f2
---
 pkgs/by-name/ya/yazi/plugins/drag/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/drag/default.nix b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
index 54d6277a8e8e..86c80d7eb581 100644
--- a/pkgs/by-name/ya/yazi/plugins/drag/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "drag.yazi";
-  version = "0-unstable-2026-02-21";
+  version = "0-unstable-2026-09-08";
 
   src = fetchFromGitHub {
     owner = "Joao-Queiroga";
     repo = "drag.yazi";
-    rev = "3dff129c52b30d8c08015e6f4ef8f2c07b299d4b";
-    hash = "sha256-nmFlh+zW3aOU+YjbfrAWQ7A6FlGaTDnq2N2gOZ5yzzc=";
+    rev = "5f6b284245086010f92403536409a6249f73f1f2";
+    hash = "sha256-VHuSCi106iP8EEwLdY91eD64kUJEye7vVHjf6sIdpQA=";
   };
 
   meta = {
