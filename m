From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.drag: 0-unstable-2026-09-08 -> 0-unstable-2026-11-17
Date: Thu, 19 Nov 2026 09:51:24 +0000
Message-ID: <590312.patch.dd14696c97d4@nixpkgs.nixlore.dev>
In-Reply-To: <590312@nixpkgs.nixlore.dev>
References: <590312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590312/commits/dd14696c97d4461489d7c55251a93250142a90b2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/Joao-Queiroga/drag.yazi/compare/5f6b284245086010f92403536409a6249f73f1f2...94de073557520c96af2c9382cd6233642f1fbc16
---
 pkgs/by-name/ya/yazi/plugins/drag/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/drag/default.nix b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
index 86c80d7eb581..7f6de2f2a456 100644
--- a/pkgs/by-name/ya/yazi/plugins/drag/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "drag.yazi";
-  version = "0-unstable-2026-09-08";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "Joao-Queiroga";
     repo = "drag.yazi";
-    rev = "5f6b284245086010f92403536409a6249f73f1f2";
-    hash = "sha256-VHuSCi106iP8EEwLdY91eD64kUJEye7vVHjf6sIdpQA=";
+    rev = "94de073557520c96af2c9382cd6233642f1fbc16";
+    hash = "sha256-nmFlh+zW3aOU+YjbfrAWQ7A6FlGaTDnq2N2gOZ5yzzc=";
   };
 
   meta = {
