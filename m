From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/resolved: nix fmt
Date: Mon, 19 Jan 2026 00:44:26 +0000
Message-ID: <481484.patch.9c8ad2ec09e1@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484/commits/9c8ad2ec09e140c12f8677b547518f4f1e6d1250
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 6b7d998d249d..51e38138a2a4 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -78,8 +78,9 @@ in
       [ "services" "resolved" "settings" "Resolve" "DNSOverTLS" ]
     )
     {
-      warnings = optional (cfg.extraConfig != "")
-        "services.resolved.extraConfig is deprecated; use services.resolved.settings.Resolve";
+      warnings = optional (
+        cfg.extraConfig != ""
+      ) "services.resolved.extraConfig is deprecated; use services.resolved.settings.Resolve";
     }
   ];
 
