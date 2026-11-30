From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] electron_40-bin,electron-chromedriver_40: drop
Date: Mon, 30 Nov 2026 09:24:27 +0000
Message-ID: <595478.patch.d6dde446aae6@nixpkgs.nixlore.dev>
In-Reply-To: <595478@nixpkgs.nixlore.dev>
References: <595478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595478/commits/d6dde446aae624a473d87b457037500879dd5547
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 481f9332e00c516a89ef6c39e9ee0088abf4cca9)
---
 pkgs/development/tools/electron/binary/info.json       | 10 ----------
 pkgs/development/tools/electron/chromedriver/info.json | 10 ----------
 pkgs/top-level/aliases.nix                             |  3 +++
 pkgs/top-level/all-packages.nix                        |  4 ----
 4 files changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index aaabc96a37f4..427405232715 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -1,14 +1,4 @@
 {
-    "40": {
-        "hashes": {
-            "aarch64-darwin": "5f84fae97bdf54457e074617acf0d362adb7d0b298311d18bea6efe97b6b301f",
-            "aarch64-linux": "1c6566cf63bed400a2b17b223c4657f199477a7389b2e540a76497d754cb2e78",
-            "armv7l-linux": "be9dd6389e49aeb237647ccb3c7683059e98fbcc33b61ae0dc26f61d29f56a35",
-            "headers": "1rq2wn46l7svsprzhs61h9c26nldacyhhwyawa863kkw68b8r5bd",
-            "x86_64-linux": "4664bf23f722c6580ba77af5beb5a2c2db31da83bedb9d402f4277d99fa57639"
-        },
-        "version": "40.10.5"
-    },
     "41": {
         "hashes": {
             "aarch64-darwin": "7497a1f398c7bcac208fce96c73d297b1d63924624361a1a21930cd666cc4bbc",
diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 8433c6d57638..66294540a888 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -1,14 +1,4 @@
 {
-    "40": {
-        "hashes": {
-            "aarch64-darwin": "cdcf197edb1d07453b7543b48303f5562284816488f8d615adeff61db0b04664",
-            "aarch64-linux": "1d9c9a5252ea3db9229ded8968ffe2c01a41e676cc18c5a4c87818de029c1442",
-            "armv7l-linux": "5f893df0d9e16ad06ceb53df5ac833298da0ce03d7e63608fcb7f64bf95ec817",
-            "headers": "1rq2wn46l7svsprzhs61h9c26nldacyhhwyawa863kkw68b8r5bd",
-            "x86_64-linux": "6c3476f46d4a7581d74093fcb4c6a24a1b45a26a562443068b91063ba0a098dc"
-        },
-        "version": "40.10.5"
-    },
     "41": {
         "hashes": {
             "aarch64-darwin": "b49ed051b571afba48e2b39815204401048f2fa4b8241f8332d4d9a41e9e39bd",
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2dbc4395ff07..adbb70983267 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -813,6 +813,7 @@ mapAliases {
   electron-chromedriver_37 = throw "electron-chromedriver_37 has been removed in favor of newer versions"; # Added 2026-03-20
   electron-chromedriver_38 = throw "electron-chromedriver_38 has been removed in favor of newer versions"; # Added 2026-07-07
   electron-chromedriver_39 = throw "electron-chromedriver_39 has been removed in favor of newer versions"; # Added 2026-11-25
+  electron-chromedriver_40 = throw "electron-chromedriver_40 has been removed in favor of newer versions"; # Added 2026-11-25
   electron_35 = throw "electron_35 has been removed in favor of newer versions"; # Added 2025-11-06
   electron_35-bin = throw "electron_35-bin has been removed in favor of newer versions"; # Added 2025-11-06
   electron_36 = throw "electron_36 has been removed in favor of newer versions"; # Added 2026-02-02
@@ -823,6 +824,8 @@ mapAliases {
   electron_38-bin = throw "electron_38-bin has been removed in favor of newer versions"; # Added 2026-07-07
   electron_39 = throw "electron_39 has been removed in favor of newer versions"; # Added 2026-11-25
   electron_39-bin = throw "electron_39-bin has been removed in favor of newer versions"; # Added 2026-11-25
+  electron_40 = throw "electron_40 has been removed in favor of newer versions"; # Added 2026-11-25
+  electron_40-bin = throw "electron_40-bin has been removed in favor of newer versions"; # Added 2026-11-25
   elementsd-simplicity = throw "'elementsd-simplicity' has been removed due to lack of maintenance, consider using 'elementsd' instead"; # Added 2025-06-04
   elixir = warnAlias "'elixir' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.elixir' instead." beamPackages.elixir; # added 2026-06-15
   elixir_1_15 = throw "'elixir_1_15' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b756b1582ea7..11b8e856208a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4372,7 +4372,6 @@ with pkgs;
   electron-source = callPackage ../development/tools/electron { };
 
   inherit (callPackages ../development/tools/electron/binary { })
-    electron_40-bin
     electron_41-bin
     electron_42-bin
     electron_43-bin
@@ -4381,7 +4380,6 @@ with pkgs;
     ;
 
   inherit (callPackages ../development/tools/electron/chromedriver { })
-    electron-chromedriver_40
     electron-chromedriver_41
     electron-chromedriver_42
     electron-chromedriver_43
@@ -4406,7 +4404,6 @@ with pkgs;
           });
       in
       {
-        electron_40 = electron_40-bin;
         electron_41 = electron_41-bin;
         electron_42 = electron_42-bin;
         electron_43 = getElectronPkg {
@@ -4423,7 +4420,6 @@ with pkgs;
         };
       }
     )
-    electron_40
     electron_41
     electron_42
     electron_43
