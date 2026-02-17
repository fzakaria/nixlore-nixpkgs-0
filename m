From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefly-iii-data-importer: create missing storage/import-jobs dir
Date: Tue, 17 Feb 2026 15:43:09 +0000
Message-ID: <491424.patch.1c775c3e8c19@nixpkgs.nixlore.dev>
In-Reply-To: <491424@nixpkgs.nixlore.dev>
References: <491424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491424/commits/1c775c3e8c1918d4b00e63186e15875cac4173b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c3ff0f1e82f6107af524302f9ced17354c617f5)
---
 nixos/modules/services/web-apps/firefly-iii-data-importer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 820d2c819101..e62d0d1de40e 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -267,6 +267,7 @@ in
           "${cfg.dataDir}/storage/framework/sessions"
           "${cfg.dataDir}/storage/framework/testing"
           "${cfg.dataDir}/storage/framework/views"
+          "${cfg.dataDir}/storage/import-jobs"
           "${cfg.dataDir}/storage/jobs"
           "${cfg.dataDir}/storage/logs"
           "${cfg.dataDir}/storage/submission-routines"
