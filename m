From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/90] nixos/nextcloud: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:07 +0000
Message-ID: <450933.patch.ca742a5176ae@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/ca742a5176aeff2750a7462164e089c976ae9a4b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index da5e02e27479..53ea41a63fe9 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -373,12 +373,12 @@ in
       description = "FQDN for the nextcloud instance.";
     };
     home = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/nextcloud";
       description = "Storage path of nextcloud.";
     };
     datadir = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = config.services.nextcloud.home;
       defaultText = lib.literalExpression "config.services.nextcloud.home";
       description = ''
