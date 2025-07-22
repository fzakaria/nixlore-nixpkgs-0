From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qbittorrent: add maintainer undefined-landmark
Date: Tue, 22 Jul 2025 15:46:51 +0000
Message-ID: <427481.patch.380cd5924bbd@nixpkgs.nixlore.dev>
In-Reply-To: <427481@nixpkgs.nixlore.dev>
References: <427481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427481/commits/380cd5924bbdbd310bcf5ce26ba35cd83e766ab6
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in PR #287923. The author agreed to add me as a maintainer
to the module after merging.
---
 nixos/modules/services/torrent/qbittorrent.nix | 5 ++++-
 nixos/tests/qbittorrent.nix                    | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index f62750a02361..44c710c6da6b 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -234,5 +234,8 @@ in
       ++ optionals (cfg.torrentingPort != null) [ cfg.torrentingPort ]
     );
   };
-  meta.maintainers = with maintainers; [ fsnkty ];
+  meta.maintainers = with maintainers; [
+    fsnkty
+    undefined-landmark
+  ];
 }
diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
index e7bafbef0631..8b322af746da 100644
--- a/nixos/tests/qbittorrent.nix
+++ b/nixos/tests/qbittorrent.nix
@@ -3,7 +3,10 @@
   name = "qbittorrent";
 
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ fsnkty ];
+    maintainers = [
+      fsnkty
+      undefined-landmark
+    ];
   };
 
   nodes = {
