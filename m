From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] rocksdb_6_23: remove
Date: Mon, 19 Oct 2026 15:17:09 +0000
Message-ID: <576026.patch.296f3f050736@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/296f3f05073621715d91268e14f5eb653fe15229
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix | 11 -----------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6bf03827c78c..e25560960a5e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2394,6 +2394,7 @@ mapAliases {
   robo = throw "'robo' was removed due to lack of in-tree maintenance"; # Added 2026-10-18
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
   rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
+  rocksdb_6_23 = throw "'rocksdb_6_23' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-pass = throw "'rofi-pass' has been removed as it is unmaintained upstream."; # Added 2026-09-04
   rofi-wayland = throw "'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd95ac19d8d8..ad86a9b2e2fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6313,17 +6313,6 @@ with pkgs;
     };
   };
 
-  rocksdb_6_23 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "6.23.3";
-    src = fetchFromGitHub {
-      owner = "meta";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
-    };
-  };
-
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
