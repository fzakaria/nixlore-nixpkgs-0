From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: fix typo in variable name: dispathcer -> dispatcher
Date: Fri, 13 Feb 2026 01:27:43 +0000
Message-ID: <489981.patch.b44354d0c8a0@nixpkgs.nixlore.dev>
In-Reply-To: <489981@nixpkgs.nixlore.dev>
References: <489981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489981/commits/b44354d0c8a0264dcb50c73b4a0823f5942d5599
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index a79599076502..b13a04ece80f 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -51,7 +51,7 @@ let
   ++ lib.optional cfg.enableMemoryLocking "-m"
   ++ cfg.extraFlags;
 
-  dispathcerScriptFile = pkgs.callPackage (
+  dispatcherScriptFile = pkgs.callPackage (
     {
       runCommand,
       srcOnly,
@@ -258,7 +258,7 @@ in
     networking.networkmanager.dispatcherScripts = lib.mkIf cfg.dispatcherScript [
       {
         type = "basic";
-        source = dispathcerScriptFile;
+        source = dispatcherScriptFile;
       }
     ];
 
