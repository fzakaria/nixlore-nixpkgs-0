From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartube: fix license
Date: Thu, 08 Oct 2026 10:09:13 +0000
Message-ID: <571671.patch.e1921955bf1b@nixpkgs.nixlore.dev>
In-Reply-To: <571671@nixpkgs.nixlore.dev>
References: <571671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571671/commits/e1921955bf1be1d96be330303117c21c37e0192b
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ta/tartube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tartube/package.nix b/pkgs/by-name/ta/tartube/package.nix
index dc03f0e92fe5..e7b9f6b9908f 100644
--- a/pkgs/by-name/ta/tartube/package.nix
+++ b/pkgs/by-name/ta/tartube/package.nix
@@ -72,7 +72,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "GUI front-end for youtube-dl";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ mkg20001 ];
     homepage = "https://tartube.sourceforge.io/";
