From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: remove no longer existing enableSSL
Date: Thu, 04 Dec 2025 00:58:08 +0000
Message-ID: <467673.patch.60519c55b6ca@nixpkgs.nixlore.dev>
In-Reply-To: <467673@nixpkgs.nixlore.dev>
References: <467673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467673/commits/60519c55b6cae7b946a6efce3cca99ab268ab9be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 123e78888b7989f2048240566ceb3d91685c8a56)
---
 nixos/modules/services/monitoring/librenms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 86f33143d27b..0fd7e40e38d4 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -642,7 +642,7 @@ in
         let
           nginxHasSSL =
             with config.services.nginx.virtualHosts."${cfg.hostname}";
-            onlySSL || enableSSL || addSSL || forceSSL;
+            onlySSL || addSSL || forceSSL;
         in
         ''
           set -euo pipefail
