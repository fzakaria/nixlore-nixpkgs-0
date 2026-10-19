From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rocksdb_8_11: remove
Date: Mon, 19 Oct 2026 15:17:11 +0000
Message-ID: <576026.patch.de8d31a90289@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/de8d31a90289c2138fa453b4f894a61cec819eae
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix | 11 -----------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b538a625086e..7831f0fd0911 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2396,6 +2396,7 @@ mapAliases {
   rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
   rocksdb_6_23 = throw "'rocksdb_6_23' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
   rocksdb_7_10 = throw "'rocksdb_7_10' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
+  rocksdb_8_11 = throw "'rocksdb_8_11' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-pass = throw "'rofi-pass' has been removed as it is unmaintained upstream."; # Added 2026-09-04
   rofi-wayland = throw "'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 011f8941f07c..6b426a708c7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6280,17 +6280,6 @@ with pkgs;
     };
   };
 
-  rocksdb_8_11 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "8.11.4";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-ZrU7G3xeimF3H2LRGBDHOq936u5pH/3nGecM4XEoWc8=";
-    };
-  };
-
   rocksdb_8_3 = rocksdb.overrideAttrs rec {
     pname = "rocksdb";
     version = "8.3.2";
