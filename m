From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] cosmic-workspaces-epoch: 1.0.13 -> 1.0.15
Date: Thu, 04 Jun 2026 02:48:37 +0000
Message-ID: <527825.patch.395f2a4f7d76@nixpkgs.nixlore.dev>
In-Reply-To: <527825@nixpkgs.nixlore.dev>
References: <527825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527825/commits/395f2a4f7d76708a0e27b95bdaf5c49139bcbac3
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-workspaces-epoch/compare/epoch-1.0.13...epoch-1.0.15
---
 pkgs/by-name/co/cosmic-workspaces-epoch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
index 2d55b4b3c5ef..42e84fb9b711 100644
--- a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
+++ b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
@@ -14,14 +14,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-workspaces-epoch";
-  version = "1.0.13";
+  version = "1.0.15";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-workspaces-epoch";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-TdV/HeqUjaQcjAUDf5IP1GVwpc1gJEuOnu3Y0MlZoVs=";
+    hash = "sha256-u4p22qpxZPdBogzrJXGomqGGxgkpD0hdXf+3YNg2VIo=";
   };
 
   cargoHash = "sha256-Z5dC3W8QoDBZWBjHwRj9MC8EScDjQwUiUcOPTRDToDA=";
