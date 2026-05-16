From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kea: fix path to dhcpd4 config file
Date: Sat, 16 May 2026 16:03:58 +0000
Message-ID: <520995.patch.2896f2cc14cb@nixpkgs.nixlore.dev>
In-Reply-To: <520995@nixpkgs.nixlore.dev>
References: <520995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520995/commits/2896f2cc14cb47984aa3a4a496b2b47441df08a9
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 nixos/modules/services/networking/kea.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 9f3e5aec5c74..99d938c14036 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -393,7 +393,7 @@ in
                 [
                   (lib.getExe' cfg.package "kea-dhcp4")
                   "-c"
-                  "etc/kea/dhcp4-server.conf"
+                  "/etc/kea/dhcp4-server.conf"
                 ]
                 ++ cfg.dhcp4.extraArgs
               );
