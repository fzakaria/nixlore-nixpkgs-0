From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/xray: Change description links
Date: Tue, 20 Jan 2026 17:53:35 +0000
Message-ID: <482023.patch.73014b366a4b@nixpkgs.nixlore.dev>
In-Reply-To: <482023@nixpkgs.nixlore.dev>
References: <482023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482023/commits/73014b366a4baed7b57023bb6ca403ddfdf9d732
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 14e154c3f576..50b493768dc8 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -12,7 +12,6 @@
         default = false;
         description = ''
           Whether to run xray server.
-
           Either `settingsFile` or `settings` must be specified.
         '';
       };
@@ -25,10 +24,8 @@
         example = "/etc/xray/config.json";
         description = ''
           The absolute path to the configuration file.
-
           Either `settingsFile` or `settings` must be specified.
-
-          See <https://www.v2fly.org/en_US/config/overview.html>.
+          See <https://xtls.github.io/en/config/>.
         '';
       };
 
@@ -51,10 +48,8 @@
         };
         description = ''
           The configuration object.
-
           Either `settingsFile` or `settings` must be specified.
-
-          See <https://www.v2fly.org/en_US/config/overview.html>.
+          See <https://xtls.github.io/en/config/>.
         '';
       };
     };
