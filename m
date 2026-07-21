From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slskd: add units to speed_limits options
Date: Tue, 21 Jul 2026 20:55:07 +0000
Message-ID: <544340.patch.b320b43ca32f@nixpkgs.nixlore.dev>
In-Reply-To: <544340@nixpkgs.nixlore.dev>
References: <544340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544340/commits/b320b43ca32f8f5999fc7cad03839231e76241c7
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 3b99fe8a6adf..581ecb1c725f 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -146,7 +146,6 @@ in
             };
 
             global = {
-              # TODO speed units
               upload = {
                 slots = mkOption {
                   type = ints.unsigned;
@@ -154,7 +153,7 @@ in
                 };
                 speed_limit = mkOption {
                   type = ints.unsigned;
-                  description = "Total upload speed limit.";
+                  description = "Total upload speed limit in kibibytes per second.";
                 };
               };
               download = {
@@ -164,8 +163,8 @@ in
                 };
                 speed_limit = mkOption {
                   type = ints.unsigned;
-                  description = "Total upload download limit";
-                };
+                  description = "Total download speed limit in kibibytes per second."; 
+                 };
               };
             };
 
