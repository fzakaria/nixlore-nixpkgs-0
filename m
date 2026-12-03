From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] python3Packages.nomadnet: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:54 +0000
Message-ID: <597230.patch.59eaced4eb44@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/59eaced4eb449f4f896127969072704de8f744d4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nomadnet/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
index d76bce9e742d..07a8c6388506 100644
--- a/pkgs/development/python-modules/nomadnet/default.nix
+++ b/pkgs/development/python-modules/nomadnet/default.nix
@@ -39,10 +39,7 @@ buildPythonPackage (finalAttrs: {
     description = "Off-grid, resilient mesh communication";
     homepage = "https://github.com/markqvist/NomadNet";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      drupol
-      fab
-    ];
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "nomadnet";
   };
 })
