From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yangson: fix license
Date: Wed, 07 Oct 2026 17:21:28 +0000
Message-ID: <571433.patch.1c53a349fe88@nixpkgs.nixlore.dev>
In-Reply-To: <571433@nixpkgs.nixlore.dev>
References: <571433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571433/commits/1c53a349fe88795c485208b48deee394ce70ed75
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/yangson/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yangson/default.nix b/pkgs/development/python-modules/yangson/default.nix
index 467ebba17796..c43c1b80d7bb 100644
--- a/pkgs/development/python-modules/yangson/default.nix
+++ b/pkgs/development/python-modules/yangson/default.nix
@@ -40,10 +40,7 @@ buildPythonPackage rec {
     description = "Library for working with data modelled in YANG";
     mainProgram = "yangson";
     homepage = "https://github.com/CZ-NIC/yangson";
-    license = with lib.licenses; [
-      gpl3Plus
-      lgpl3Plus
-    ];
+    license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
   };
 }
