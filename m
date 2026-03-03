From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yash: 2.60 -> 2.61
Date: Tue, 03 Mar 2026 14:03:25 +0000
Message-ID: <496225.patch.88bb95f3628e@nixpkgs.nixlore.dev>
In-Reply-To: <496225@nixpkgs.nixlore.dev>
References: <496225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496225/commits/88bb95f3628e3fecf6d10cb4fac4c04facab187b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yash/package.nix b/pkgs/by-name/ya/yash/package.nix
index 41736ab834a1..faf8dca5497d 100644
--- a/pkgs/by-name/ya/yash/package.nix
+++ b/pkgs/by-name/ya/yash/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yash";
-  version = "2.60";
+  version = "2.61";
 
   src = fetchFromGitHub {
     owner = "magicant";
     repo = "yash";
     rev = finalAttrs.version;
-    hash = "sha256-iHM1f+zdYsfuqmyel+vlFi+TQukmN91SyZCHJLXPnTs=";
+    hash = "sha256-ih5BXzhG/DNeWghptXXTXVbZLT63AE8blWTzzfssqXU=";
   };
 
   strictDeps = true;
