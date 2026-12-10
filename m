From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] python3Packages.ffpyplayer: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:57 +0000
Message-ID: <600188.patch.613fe9415450@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/613fe9415450ab0ed230d404c1827a772c2ad3ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 470939266479d7ac1dafaaa336d5d2540f79f0dc)
---
 pkgs/development/python-modules/ffpyplayer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
index 5d259e5c675e..87121dd911eb 100644
--- a/pkgs/development/python-modules/ffpyplayer/default.nix
+++ b/pkgs/development/python-modules/ffpyplayer/default.nix
@@ -69,6 +69,6 @@ buildPythonPackage (finalAttrs: {
     description = "A cython implementation of an ffmpeg based player";
     homepage = "https://github.com/matham/ffpyplayer";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
   };
 })
