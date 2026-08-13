From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nextcloud: change log_type default to systemd
Date: Thu, 13 Aug 2026 20:57:08 +0000
Message-ID: <552421.patch.50d2d6b9e545@nixpkgs.nixlore.dev>
In-Reply-To: <552421@nixpkgs.nixlore.dev>
References: <552421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552421/commits/50d2d6b9e54585d38784e19a4817b1da87e10faa
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index ab087cbce682..d566759a8dec 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -900,7 +900,7 @@ in
               "syslog"
               "systemd"
             ];
-            default = "syslog";
+            default = "systemd";
             description = ''
               Logging backend to use.
               systemd automatically adds the php-systemd extensions to services.nextcloud.phpExtraExtensions.
