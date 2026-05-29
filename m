From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent: drop trailing slash from `profileDir`
Date: Fri, 29 May 2026 07:57:25 +0000
Message-ID: <525469.patch.084c166151e9@nixpkgs.nixlore.dev>
In-Reply-To: <525469@nixpkgs.nixlore.dev>
References: <525469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525469/commits/084c166151e93dfacb5b0608a1baea903552d435
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qbittorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 8c17fafc74b5..57b2d36b25fe 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -75,7 +75,7 @@ in
 
     profileDir = mkOption {
       type = path;
-      default = "/var/lib/qBittorrent/";
+      default = "/var/lib/qBittorrent";
       description = "the path passed to qbittorrent via --profile.";
     };
 
