From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.dissect-util: update license
Date: Thu, 22 Jan 2026 11:24:07 +0000
Message-ID: <482648.patch.ce06c5628290@nixpkgs.nixlore.dev>
In-Reply-To: <482648@nixpkgs.nixlore.dev>
References: <482648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482648/commits/ce06c5628290da1d527eff416ac2507254b7c3b7
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With dissect.util release 3.5 the license changed to Apache 2.0.

https://github.com/fox-it/dissect.util/releases/tag/3.5
---
 pkgs/development/python-modules/dissect-util/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dissect-util/default.nix b/pkgs/development/python-modules/dissect-util/default.nix
index 407d3d3a3e76..8f7141e517fe 100644
--- a/pkgs/development/python-modules/dissect-util/default.nix
+++ b/pkgs/development/python-modules/dissect-util/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     description = "Dissect module implementing various utility functions for the other Dissect modules";
     homepage = "https://github.com/fox-it/dissect.util";
     changelog = "https://github.com/fox-it/dissect.util/releases/tag/${src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "dump-nskeyedarchiver";
   };
