From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock: hand over maintainership euxane -> colinsane
Date: Sun, 22 Nov 2026 23:35:03 +0000
Message-ID: <591904.patch.27451e67ca70@nixpkgs.nixlore.dev>
In-Reply-To: <591904@nixpkgs.nixlore.dev>
References: <591904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591904/commits/27451e67ca7061b80bda10ba7022f2add7c62a0e
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/590978#issuecomment-7086576245
---
 pkgs/by-name/mp/mpv/scripts/sponsorblock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
index b65646c079a5..eaa8ad6ae6b1 100644
--- a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
@@ -47,6 +47,6 @@ buildLua {
     description = "Script for mpv to skip sponsored segments of YouTube videos";
     homepage = "https://github.com/po5/mpv_sponsorblock";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = with lib.maintainers; [ colinsane ];
   };
 }
