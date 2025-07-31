From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] nixos/prosody: minor formatting cleanup
Date: Thu, 31 Jul 2025 22:22:53 +0000
Message-ID: <429967.patch.d323803eee83@nixpkgs.nixlore.dev>
In-Reply-To: <429967@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967/commits/d323803eee83a3654648f412e1111f0797545ab7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 657ee76576bb..7810e4488b7f 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -524,7 +524,6 @@ let
       admins = ${toLua cfg.admins}
 
       modules_enabled = {
-
         ${lib.concatStringsSep "\n  " (
           lib.mapAttrsToList (name: val: optionalString val "${toLua name};") cfg.modules
         )}
@@ -590,7 +589,6 @@ let
         '') cfg.virtualHosts
       )}
     '';
-
 in
 {
   options = {
