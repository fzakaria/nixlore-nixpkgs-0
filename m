From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/{,tests/}qui: add connor-grady as maintainer
Date: Sun, 21 Jun 2026 19:12:51 +0000
Message-ID: <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
In-Reply-To: <533995@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995/commits/f03d4697d2b68bdf4f1f6c546e5d946f37b1ac2b
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qui.nix | 5 ++++-
 nixos/tests/qui.nix                    | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
index 8ab64e00e5eb..9a4e2fca2711 100644
--- a/nixos/modules/services/torrent/qui.nix
+++ b/nixos/modules/services/torrent/qui.nix
@@ -276,5 +276,8 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ undefined-landmark ];
+  meta.maintainers = with maintainers; [
+    connor-grady
+    undefined-landmark
+  ];
 }
diff --git a/nixos/tests/qui.nix b/nixos/tests/qui.nix
index b258bbb56a0d..2431ac3065b8 100644
--- a/nixos/tests/qui.nix
+++ b/nixos/tests/qui.nix
@@ -5,7 +5,10 @@ in
 
 {
   name = "qui";
-  meta.maintainers = with lib.maintainers; [ undefined-landmark ];
+  meta.maintainers = with lib.maintainers; [
+    connor-grady
+    undefined-landmark
+  ];
 
   nodes.machine = {
     services.qui.enable = true;
