From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/netbox: fix typo in removed option
Date: Mon, 24 Aug 2026 18:00:52 +0000
Message-ID: <556140.patch.b68b2d0c730c@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140/commits/b68b2d0c730cdf05387b62d6106a9839c92d7af4
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/netbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 657de456db11..3bf417d9129c 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -122,7 +122,7 @@ in
       [ "services" "netbox" "ldapConfigPath" ]
       [ "services" "netbox" "ldapConfigFile" ]
     )
-    (mkRemovedOptionModule [ "services" "nginx" "gunicornArgs" ] ''
+    (mkRemovedOptionModule [ "services" "netbox" "gunicornArgs" ] ''
       Removed in favor of `services.netbox.gunicorn.extraArgs`, an attribute set passed to `lib.cli.toCommandLineGNU`.
     '')
   ];
