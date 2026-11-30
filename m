From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] electron_42-bin,electron-chromedriver_42: drop
Date: Mon, 30 Nov 2026 09:24:28 +0000
Message-ID: <595478.patch.68948d78b9fe@nixpkgs.nixlore.dev>
In-Reply-To: <595478@nixpkgs.nixlore.dev>
References: <595478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595478/commits/68948d78b9fe79444d80b81eadcd104048cf7d82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a9063d1eec79c279820d8aaf41a9ee5b26cfbbf)
---
 pkgs/development/tools/electron/binary/info.json       | 10 ----------
 pkgs/development/tools/electron/chromedriver/info.json | 10 ----------
 pkgs/top-level/aliases.nix                             |  3 +++
 pkgs/top-level/all-packages.nix                        |  4 ----
 4 files changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 427405232715..6027dc4ed829 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -9,16 +9,6 @@
         },
         "version": "41.10.7"
     },
-    "42": {
-        "hashes": {
-            "aarch64-darwin": "07bb5205c7e6c94cc1b254e0f71b9f924add59307cfe20efd5dac8e50a1a360e",
-            "aarch64-linux": "7a2325a068b39271166bc93e21996047fd82e207e603ca37fe8350347851908e",
-            "armv7l-linux": "10c007a4da8e1d70127f739771caf7ffba92d87d15c7ee305d2f0870206de762",
-            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "c703693e5df41a413dd0464888bbabc8537a7000fb6d6e4f027fea0e90481a96"
-        },
-        "version": "42.11.18"
-    },
     "43": {
         "hashes": {
             "aarch64-darwin": "d48d1b50bb4afa3e96991c350cff5ef0d493731456b13c003bc4f354f5909dcb",
diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 66294540a888..ea0e7792fec6 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -9,16 +9,6 @@
         },
         "version": "41.10.7"
     },
-    "42": {
-        "hashes": {
-            "aarch64-darwin": "9c928bc8ea6c7fcfc66bff2fd9ae5307c705717dd13ffaa76474de0ab6aee616",
-            "aarch64-linux": "8f17afed5c1b69a48e767d868e0282f5c57d0c3fcc946fd0d98a126b52b8fc5a",
-            "armv7l-linux": "b80329d73c5cc0d76c74d1cb94f0ecb15899e525432f77af4a02a4f2c771589f",
-            "headers": "01yk8qsddgpx89lggmsn0735kjkci4fqkfv300p39qm7pd4lwgs5",
-            "x86_64-linux": "37977f55379613baed1275d9be9bbd325686643450ace265ebd91a0dc20ea6f1"
-        },
-        "version": "42.11.18"
-    },
     "43": {
         "hashes": {
             "aarch64-darwin": "a9817b6b1bce10815f9992a8aefffcf078bc8697961cd242d64043e15d632f0a",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index adbb70983267..104cd6d7ae5a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -814,6 +814,7 @@ mapAliases {
   electron-chromedriver_38 = throw "electron-chromedriver_38 has been removed in favor of newer versions"; # Added 2026-07-07
   electron-chromedriver_39 = throw "electron-chromedriver_39 has been removed in favor of newer versions"; # Added 2026-11-25
   electron-chromedriver_40 = throw "electron-chromedriver_40 has been removed in favor of newer versions"; # Added 2026-11-25
+  electron-chromedriver_42 = throw "electron-chromedriver_42 has been removed in favor of newer versions"; # Added 2026-11-25
   electron_35 = throw "electron_35 has been removed in favor of newer versions"; # Added 2025-11-06
   electron_35-bin = throw "electron_35-bin has been removed in favor of newer versions"; # Added 2025-11-06
   electron_36 = throw "electron_36 has been removed in favor of newer versions"; # Added 2026-02-02
@@ -826,6 +827,8 @@ mapAliases {
   electron_39-bin = throw "electron_39-bin has been removed in favor of newer versions"; # Added 2026-11-25
   electron_40 = throw "electron_40 has been removed in favor of newer versions"; # Added 2026-11-25
   electron_40-bin = throw "electron_40-bin has been removed in favor of newer versions"; # Added 2026-11-25
+  electron_42 = throw "electron_42 has been removed in favor of newer versions"; # Added 2026-11-25
+  electron_42-bin = throw "electron_42-bin has been removed in favor of newer versions"; # Added 2026-11-25
   elementsd-simplicity = throw "'elementsd-simplicity' has been removed due to lack of maintenance, consider using 'elementsd' instead"; # Added 2025-06-04
   elixir = warnAlias "'elixir' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.elixir' instead." beamPackages.elixir; # added 2026-06-15
   elixir_1_15 = throw "'elixir_1_15' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11b8e856208a..20fb45424cf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4373,7 +4373,6 @@ with pkgs;
 
   inherit (callPackages ../development/tools/electron/binary { })
     electron_41-bin
-    electron_42-bin
     electron_43-bin
     electron_44-bin
     electron_45-bin
@@ -4381,7 +4380,6 @@ with pkgs;
 
   inherit (callPackages ../development/tools/electron/chromedriver { })
     electron-chromedriver_41
-    electron-chromedriver_42
     electron-chromedriver_43
     electron-chromedriver_44
     electron-chromedriver_45
@@ -4405,7 +4403,6 @@ with pkgs;
       in
       {
         electron_41 = electron_41-bin;
-        electron_42 = electron_42-bin;
         electron_43 = getElectronPkg {
           src = electron-source.electron_43;
           bin = electron_43-bin;
@@ -4421,7 +4418,6 @@ with pkgs;
       }
     )
     electron_41
-    electron_42
     electron_43
     electron_44
     electron_45
