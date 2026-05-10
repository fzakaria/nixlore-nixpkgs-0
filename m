From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qbittorrent: add connor-grady as maintainer
Date: Sun, 10 May 2026 08:16:01 +0000
Message-ID: <518616.patch.1978c5f4f713@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616/commits/1978c5f4f7131f75e7129d9c78b84b8ca85f7231
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qbittorrent.nix | 1 +
 nixos/tests/qbittorrent.nix                    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index d3557af5ca7b..f588995075b5 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -256,6 +256,7 @@ in
     );
   };
   meta.maintainers = with maintainers; [
+    connor-grady
     fsnkty
     undefined-landmark
   ];
diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
index 3da8c9ec7a12..70e424e4c8e0 100644
--- a/nixos/tests/qbittorrent.nix
+++ b/nixos/tests/qbittorrent.nix
@@ -4,6 +4,7 @@
 
   meta = with pkgs.lib.maintainers; {
     maintainers = [
+      connor-grady
       fsnkty
       undefined-landmark
     ];
