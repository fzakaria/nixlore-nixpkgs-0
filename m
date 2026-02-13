From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit: 3.13.2 -> 3.13.3
Date: Fri, 13 Feb 2026 13:13:45 +0000
Message-ID: <490111.patch.b096aed5d150@nixpkgs.nixlore.dev>
In-Reply-To: <490111@nixpkgs.nixlore.dev>
References: <490111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490111/commits/b096aed5d15012c1cf3ce42bdda8437abe35078b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.gerritcodereview.com/3.13.html#3133

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 7ce0a14de9cfd3d7aa2a43c4150ac1591a3177b2)
---
 pkgs/by-name/ge/gerrit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index db43704d7967..a3a4f0c0691c 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gerrit";
-  version = "3.13.2";
+  version = "3.13.3";
 
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${finalAttrs.version}.war";
-    hash = "sha256-FVfmruKxPR6SQQsbGD0QTOzaAxdZkJaPky4PSEgWTQ8=";
+    hash = "sha256-kWS7bNE3WARqBGVesZIAvMAqjaJEvnAfwf9qihZ7nlI=";
   };
 
   buildCommand = ''
