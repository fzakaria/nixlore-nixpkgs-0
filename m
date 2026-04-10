From: "julian1" <mail@julian1.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: 1.1 fix sheetmetal workbench addon
Date: Fri, 10 Apr 2026 03:03:29 +0000
Message-ID: <508506.patch.aec5dcbd7a3b@nixpkgs.nixlore.dev>
In-Reply-To: <508506@nixpkgs.nixlore.dev>
References: <508506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508506/commits/aec5dcbd7a3b58fab0257feeab4f5f30ceb7e2a4
X-GitHub-Login: julian1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 6c7d484c1940..400f9f782eab 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -48,6 +48,7 @@ let
     scipy
     shiboken6
     vtk
+    networkx # for sheetmetal plugin
   ];
 
   freecad-utils = callPackage ./freecad-utils.nix { inherit (python3Packages) python; };
