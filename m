From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] thunar-dropbox-plugin: remove xfce scope references
Date: Sat, 27 Dec 2025 02:31:46 +0000
Message-ID: <474484.patch.5b4dddd9509a@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/5b4dddd9509a3c8cf66665e729e506287c532b91
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunar-dropbox-plugin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/th/thunar-dropbox-plugin/package.nix b/pkgs/by-name/th/thunar-dropbox-plugin/package.nix
index f4020c7e0f4a..e90f14845618 100644
--- a/pkgs/by-name/th/thunar-dropbox-plugin/package.nix
+++ b/pkgs/by-name/th/thunar-dropbox-plugin/package.nix
@@ -7,7 +7,6 @@
   thunar,
   cmake,
   ninja,
-  xfce,
   gitUpdater,
 }:
 
