From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.xiaomi_home: 0.4.3 -> 0.4.4
Date: Sat, 15 Nov 2025 03:01:11 +0000
Message-ID: <461798.patch.5dbfb43286bf@nixpkgs.nixlore.dev>
In-Reply-To: <461798@nixpkgs.nixlore.dev>
References: <461798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461798/commits/5dbfb43286bf4f2fc7f6d523152333a21656c50d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/xiaomi_home/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix
index 550928be1124..630726722862 100644
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "XiaoMi";
   domain = "xiaomi_home";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "XiaoMi";
     repo = "ha_xiaomi_home";
     rev = "v${version}";
-    hash = "sha256-L5rFnbaggJbwLNo9a6ZpbPF58Ip8QSpHIiCGdjYxVqI=";
+    hash = "sha256-7sg8iOeO+7RgGZmGCKT5X5zfUUzt4oRJCPciLIPdIJ0=";
   };
 
   dependencies = [
