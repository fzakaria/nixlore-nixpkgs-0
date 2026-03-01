From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] fix: typo Adresses -> Addresses in kavita.nix
Date: Sun, 01 Mar 2026 13:35:23 +0000
Message-ID: <495519.patch.1cceecb6e5ab@nixpkgs.nixlore.dev>
In-Reply-To: <495519@nixpkgs.nixlore.dev>
References: <495519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495519/commits/1cceecb6e5abdfcde33e47671f3b0b78e9688667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41f5e21d81dec18a1967da9f2f4e69adef34872e)
---
 nixos/modules/services/web-apps/kavita.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index bd42fb0885b3..6196fd15f9b3 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -15,12 +15,12 @@ in
 {
   imports = [
     (lib.mkChangedOptionModule
-      [ "services" "kavita" "ipAdresses" ]
+      [ "services" "kavita" "ipAddresses" ]
       [ "services" "kavita" "settings" "IpAddresses" ]
       (
         config:
         let
-          value = lib.getAttrFromPath [ "services" "kavita" "ipAdresses" ] config;
+          value = lib.getAttrFromPath [ "services" "kavita" "ipAddresses" ] config;
         in
         lib.concatStringsSep "," value
       )
