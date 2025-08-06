From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icingaweb2: correct services.icingaweb2.generalConfig example
Date: Wed, 06 Aug 2025 16:03:36 +0000
Message-ID: <431489.patch.6cff0712601c@nixpkgs.nixlore.dev>
In-Reply-To: <431489@nixpkgs.nixlore.dev>
References: <431489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431489/commits/6cff0712601ce517c46efc2f392f298898efc7b2
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
index 880ae5f55994..41d142e70d4d 100644
--- a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
+++ b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
@@ -83,8 +83,8 @@ in
       type = nullOr attrs;
       default = null;
       example = {
-        general = {
-          showStacktraces = 1;
+        global = {
+          show_stacktraces = 1;
           config_resource = "icingaweb_db";
         };
         logging = {
