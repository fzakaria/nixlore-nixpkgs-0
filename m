From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] electron_39-bin,electron-chromedriver_39: drop
Date: Mon, 30 Nov 2026 09:24:26 +0000
Message-ID: <595478.patch.549e25f68a6f@nixpkgs.nixlore.dev>
In-Reply-To: <595478@nixpkgs.nixlore.dev>
References: <595478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595478/commits/549e25f68a6ff8fa9d9593feb5baec3de6498ed2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81df1ba01382ffc6b70c19628ba8d3273a58c5e4)
---
 pkgs/development/tools/electron/binary/info.json       | 10 ----------
 pkgs/development/tools/electron/chromedriver/info.json | 10 ----------
 pkgs/top-level/aliases.nix                             |  3 +++
 pkgs/top-level/all-packages.nix                        |  4 ----
 4 files changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 983197beee64..aaabc96a37f4 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -1,14 +1,4 @@
 {
-    "39": {
-        "hashes": {
-            "aarch64-darwin": "f7e3ed2cc34dd2eba3f2a95234b576fe8082d35fb133e482102c08105f298572",
-            "aarch64-linux": "8d01f0063ce2cc83a68b5c723db813c2bb8621ff63ba2ddec786a589baef7247",
-            "armv7l-linux": "6e4d0d96b5ed98b9973868b8ea6234a5511cae866f15e586be7003a753b7afcc",
-            "headers": "0sb9biq3z92f32dklisiax9pk5kj8yhwvihchcsp6v4vag7jx45v",
-            "x86_64-linux": "92e8b031fa5327c78a972279fd75fc8503fcd1773401809f4557e4de583eabd1"
-        },
-        "version": "39.8.10"
-    },
     "40": {
         "hashes": {
             "aarch64-darwin": "5f84fae97bdf54457e074617acf0d362adb7d0b298311d18bea6efe97b6b301f",
diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 05877c1102f9..8433c6d57638 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -1,14 +1,4 @@
 {
-    "39": {
-        "hashes": {
-            "aarch64-darwin": "c21e261f8047a51c5a2e8d5ad19fc66d9f389c215bd2ada680c3ea39618f3f90",
-            "aarch64-linux": "c6fa8afa312dd4fa13ab4c34ea1a97481f8225cf78f3cc8bbe2dedf27fa0f2b0",
-            "armv7l-linux": "68963e6ab1d9eae92776782f194a31c9c48db2371d6a4c70058b4495cc244d2b",
-            "headers": "0sb9biq3z92f32dklisiax9pk5kj8yhwvihchcsp6v4vag7jx45v",
-            "x86_64-linux": "90dc451e7faad8e2efb4aa6a01e74195b607896a29f168f2f60a8eaf92af0e33"
-        },
-        "version": "39.8.10"
-    },
     "40": {
         "hashes": {
             "aarch64-darwin": "cdcf197edb1d07453b7543b48303f5562284816488f8d615adeff61db0b04664",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e206768e51d5..2dbc4395ff07 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -812,6 +812,7 @@ mapAliases {
   electron-chromedriver_36 = throw "electron-chromedriver_36 has been removed in favor of newer versions"; # Added 2026-02-02
   electron-chromedriver_37 = throw "electron-chromedriver_37 has been removed in favor of newer versions"; # Added 2026-03-20
   electron-chromedriver_38 = throw "electron-chromedriver_38 has been removed in favor of newer versions"; # Added 2026-07-07
+  electron-chromedriver_39 = throw "electron-chromedriver_39 has been removed in favor of newer versions"; # Added 2026-11-25
   electron_35 = throw "electron_35 has been removed in favor of newer versions"; # Added 2025-11-06
   electron_35-bin = throw "electron_35-bin has been removed in favor of newer versions"; # Added 2025-11-06
   electron_36 = throw "electron_36 has been removed in favor of newer versions"; # Added 2026-02-02
@@ -820,6 +821,8 @@ mapAliases {
   electron_37-bin = throw "electron_37-bin has been removed in favor of newer versions"; # Added 2026-03-20
   electron_38 = throw "electron_38 has been removed in favor of newer versions"; # Added 2026-07-07
   electron_38-bin = throw "electron_38-bin has been removed in favor of newer versions"; # Added 2026-07-07
+  electron_39 = throw "electron_39 has been removed in favor of newer versions"; # Added 2026-11-25
+  electron_39-bin = throw "electron_39-bin has been removed in favor of newer versions"; # Added 2026-11-25
   elementsd-simplicity = throw "'elementsd-simplicity' has been removed due to lack of maintenance, consider using 'elementsd' instead"; # Added 2025-06-04
   elixir = warnAlias "'elixir' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.elixir' instead." beamPackages.elixir; # added 2026-06-15
   elixir_1_15 = throw "'elixir_1_15' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 854a93e965c2..b756b1582ea7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4372,7 +4372,6 @@ with pkgs;
   electron-source = callPackage ../development/tools/electron { };
 
   inherit (callPackages ../development/tools/electron/binary { })
-    electron_39-bin
     electron_40-bin
     electron_41-bin
     electron_42-bin
@@ -4382,7 +4381,6 @@ with pkgs;
     ;
 
   inherit (callPackages ../development/tools/electron/chromedriver { })
-    electron-chromedriver_39
     electron-chromedriver_40
     electron-chromedriver_41
     electron-chromedriver_42
@@ -4408,7 +4406,6 @@ with pkgs;
           });
       in
       {
-        electron_39 = electron_39-bin;
         electron_40 = electron_40-bin;
         electron_41 = electron_41-bin;
         electron_42 = electron_42-bin;
@@ -4426,7 +4423,6 @@ with pkgs;
         };
       }
     )
-    electron_39
     electron_40
     electron_41
     electron_42
