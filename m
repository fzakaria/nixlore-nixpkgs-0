From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] python3Packages.nomadnet: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:54 +0000
Message-ID: <600188.patch.2eb5f9a71d85@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/2eb5f9a71d85506bbb74af763b53554e08ec3e29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59eaced4eb449f4f896127969072704de8f744d4)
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
