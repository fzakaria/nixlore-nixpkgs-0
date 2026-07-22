From: "julian1" <mail@julian1.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: 1.1 fix sheetmetal workbench addon
Date: Wed, 22 Jul 2026 07:54:37 +0000
Message-ID: <544466.patch.fdb1e02ef9f1@nixpkgs.nixlore.dev>
In-Reply-To: <544466@nixpkgs.nixlore.dev>
References: <544466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544466/commits/fdb1e02ef9f18d1fc6933370f2eb3efb594b5bc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aec5dcbd7a3b58fab0257feeab4f5f30ceb7e2a4)
---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index be6ac17a6033..a6c61d1c4bd2 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -50,6 +50,7 @@ let
     scipy
     shiboken6
     vtk
+    networkx # for sheetmetal plugin
   ];
 
   freecad-utils = callPackage ./freecad-utils.nix { inherit (python3Packages) python; };
