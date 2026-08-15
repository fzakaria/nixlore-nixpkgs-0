From: "Thomas Bemme" <thomas.bemme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: 153.0.3-1 -> 153.0.4-1
Date: Sat, 15 Aug 2026 06:26:56 +0000
Message-ID: <552894.patch.01708fbeb431@nixpkgs.nixlore.dev>
In-Reply-To: <552894@nixpkgs.nixlore.dev>
References: <552894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552894/commits/01708fbeb431459f8df09fec854078707bbe83b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0b889ca22bbd3cdae05299b07157a59d95ab08f)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix |  5 ++++-
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index dca96ea94fb5..e633da31cc11 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -38,7 +38,10 @@ rec {
     rm -rf toolkit/components/ml/vendor/openai
 
     cp -r ${source}/themes/browser .
-    cp ${source}/assets/search-config.json services/settings/dumps/main/search-config.json
+    cp ${source}/assets/search-config-v2.json services/settings/dumps/main/search-config-v2.json
+    cp ${source}/assets/search-config-icons.json services/settings/dumps/main/search-config-icons.json
+    cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c services/settings/dumps/main/search-config-icons
+    cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c.meta.json services/settings/dumps/main/search-config-icons
     sed -i '/MOZ_SERVICES_HEALTHREPORT/ s/True/False/' browser/moz.configure
 
     cp ${source}/patches/pref-pane/category-librewolf.svg browser/themes/shared/preferences
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 025d8ea759f2..07577047724b 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "153.0.3-1",
+  "packageVersion": "153.0.4-1",
   "source": {
-    "rev": "153.0.3-1",
-    "hash": "sha256-ND8ESSw/7SHUW0h+5LaYVKGHYNWUjBa9PLvRYb13N4Q="
+    "rev": "153.0.4-1",
+    "hash": "sha256-Wa62qksr9/N768dqbTuJ7etZkTbe7QPSXQ4w7YD1xRE="
   },
   "firefox": {
-    "version": "153.0.3",
-    "hash": "sha512-RJ8wxRyU9T3yzrReJ9eickJpySlRkVkUnenI9j95evLByytc0Kaq9nMmzP0MI8Ez/WgxuDKvGiWGMtpahkgkvA=="
+    "version": "153.0.4",
+    "hash": "sha512-kIG+7X8IeXwhKAlBac+Vr0o14gj9IrunCb+xoZ4V0VqkhPzK5xFU0q4P+VW/YpzWNMx+1rGANxrqeS2vfGif9w=="
   }
 }
