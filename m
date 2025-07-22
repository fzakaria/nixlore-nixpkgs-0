From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] zoom-us: maintainers := philiptaron & ryan2yin & yarny
Date: Tue, 22 Jul 2025 18:27:19 +0000
Message-ID: <427532.patch.1b174ef64614@nixpkgs.nixlore.dev>
In-Reply-To: <427532@nixpkgs.nixlore.dev>
References: <427532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427532/commits/1b174ef64614aa1d258ef2962207f569ee29e2fe
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b1cb045a4e2f5f830488b5119707a83a2aa328b)
---
 pkgs/by-name/zo/zoom-us/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 76dbb55b8406..740dec92b317 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -151,8 +151,9 @@ let
       license = lib.licenses.unfree;
       platforms = builtins.attrNames srcs;
       maintainers = with lib.maintainers; [
-        danbst
-        tadfisher
+        philiptaron
+        ryan4yin
+        yarny
       ];
       mainProgram = "zoom";
     };
