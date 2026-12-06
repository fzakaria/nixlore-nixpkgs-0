From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: 10.0.9 -> 10.0.10
Date: Sun, 06 Dec 2026 13:57:24 +0000
Message-ID: <598318.patch.e786d8d1dd11@nixpkgs.nixlore.dev>
In-Reply-To: <598318@nixpkgs.nixlore.dev>
References: <598318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598318/commits/e786d8d1dd11be38ec7436ccba0a77a0ec320bc8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c1510412d30f7002b15f9c4592179412a727124)
---
 pkgs/by-name/zo/zotero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index bdcc8a2ceece..855d64fe0f77 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -48,14 +48,14 @@ let
   };
 
   pname = "zotero";
-  version = "10.0.9";
+  version = "10.0.10";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "zotero";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-obcPnD+Guryg8i/oI5EpizC20Ev6NNew0abH6yk5KHo=";
+    hash = "sha256-nPXlJiNib1avRLh3H3fKIqlAmok8QUCCaetsSFSxcro=";
   };
 
   pdf-js = buildNpmPackage {
