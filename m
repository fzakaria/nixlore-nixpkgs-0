From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/90] nixos/nextcloud/notify_push: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:08 +0000
Message-ID: <450933.patch.a0ca1f00bb27@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/a0ca1f00bb2706e3b71d185c50fbda596f3235f8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index ce4986b2cfa2..50e17396bfa2 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -17,7 +17,7 @@ in
     package = lib.mkPackageOption pkgs "nextcloud-notify_push" { };
 
     socketPath = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/run/nextcloud-notify_push/sock";
       description = "Socket path to use for notify_push";
     };
