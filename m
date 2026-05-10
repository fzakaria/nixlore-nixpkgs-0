From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunatask: 2.1.27 -> 2.1.28
Date: Sun, 10 May 2026 08:17:41 +0000
Message-ID: <518617.patch.e07fd73eb796@nixpkgs.nixlore.dev>
In-Reply-To: <518617@nixpkgs.nixlore.dev>
References: <518617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518617/commits/e07fd73eb7963bd0b79f90483c50de193f762c5a
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunatask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index a9e977012d7b..6e9f57bcb55c 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -6,12 +6,12 @@
 }:
 
 let
-  version = "2.1.27";
+  version = "2.1.28";
   pname = "lunatask";
 
   src = fetchurl {
     url = "https://github.com/lunatask/lunatask/releases/download/v${version}/Lunatask-${version}.AppImage";
-    hash = "sha256-dykJVvH+Gf1KjPmKOk+z7tMIZIpHV5w/hHfHcpaNK8I=";
+    hash = "sha256-ojsep3WVHbaUSZWVoDn8XRtjeriLcNrhzS7bFdh7/6A=";
   };
 
   appimageContents = appimageTools.extract {
