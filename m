From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.xiaomi_home: 0.4.5 -> 0.4.6
Date: Wed, 24 Dec 2025 10:03:39 +0000
Message-ID: <473822.patch.c58c1b1d7de4@nixpkgs.nixlore.dev>
In-Reply-To: <473822@nixpkgs.nixlore.dev>
References: <473822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473822/commits/c58c1b1d7de4c87b53f1b2a6a091fbf4f6ddf1af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/xiaomi_home/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix
index b9d5ef27d8a4..36a0b39d6103 100644
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "XiaoMi";
   domain = "xiaomi_home";
-  version = "0.4.5";
+  version = "0.4.6";
 
   src = fetchFromGitHub {
     owner = "XiaoMi";
     repo = "ha_xiaomi_home";
     rev = "v${version}";
-    hash = "sha256-uwerYCqaqGwOFKZ0uIU78t7+U6U+KqQCQFjLiy623Dg=";
+    hash = "sha256-YvQ9Fzk+WAIqtYyv6j2terPfR3bLer6GgcK1GBdpctg=";
   };
 
   dependencies = [
