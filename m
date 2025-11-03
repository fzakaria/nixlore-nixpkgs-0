From: "Pim Snel" <post@pimsnel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] use imple true
Date: Mon, 03 Nov 2025 19:57:07 +0000
Message-ID: <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
In-Reply-To: <458221@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221/commits/7ce2f05b5072e3747b426d2026cc4a1099b2f474
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/web-apps/documenso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
index 7f9dd2b71876..99413fd72654 100644
--- a/nixos/modules/services/web-apps/documenso.nix
+++ b/nixos/modules/services/web-apps/documenso.nix
@@ -130,7 +130,7 @@ in
     ];
 
     services.postgresql = lib.optionalAttrs (cfg.database.createLocally) {
-      enable = lib.mkDefault true;
+      enable = true;
 
       ensureDatabases = [ cfg.database.name ];
       ensureUsers = [
