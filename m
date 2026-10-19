From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rocksdb_7_10: remove
Date: Mon, 19 Oct 2026 15:17:10 +0000
Message-ID: <576026.patch.ca962d20e0b2@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/ca962d20e0b253a4c00bb5a594bbfdbfac5f2769
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix | 11 -----------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e25560960a5e..b538a625086e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2395,6 +2395,7 @@ mapAliases {
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
   rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
   rocksdb_6_23 = throw "'rocksdb_6_23' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
+  rocksdb_7_10 = throw "'rocksdb_7_10' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-pass = throw "'rofi-pass' has been removed as it is unmaintained upstream."; # Added 2026-09-04
   rofi-wayland = throw "'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad86a9b2e2fa..011f8941f07c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6302,17 +6302,6 @@ with pkgs;
     };
   };
 
-  rocksdb_7_10 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "7.10.2";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-U2ReSrJwjAXUdRmwixC0DQXht/h/6rV8SOf5e2NozIs=";
-    };
-  };
-
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
