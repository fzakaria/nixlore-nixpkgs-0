From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: drop nazarewk from maintainers
Date: Tue, 20 Oct 2026 06:54:49 +0000
Message-ID: <576261.patch.7afe8d85c7dd@nixpkgs.nixlore.dev>
In-Reply-To: <576261@nixpkgs.nixlore.dev>
References: <576261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576261/commits/7afe8d85c7dd74468392c0ce3dc2bd1c2a2bf47b
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 5 +----
 pkgs/by-name/ne/netbird/package.nix           | 1 -
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index d2fe3de9db97..1142a216ed4f 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -14,7 +14,6 @@ let
     getExe
     listToAttrs
     literalExpression
-    maintainers
     makeBinPath
     mapAttrs'
     mapAttrsToList
@@ -73,9 +72,7 @@ let
   nixosConfig = config;
 in
 {
-  meta.maintainers = with maintainers; [
-    nazarewk
-  ];
+  meta.maintainers = [ ];
   meta.doc = ./netbird.md;
 
   imports = [
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index ce8abbf97fbe..4843781cbb00 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -221,7 +221,6 @@ buildGoModule (finalAttrs: {
     description = "Connect your devices into a single secure private WireGuard®-based mesh network with SSO/MFA and simple access controls";
     license = component.license;
     maintainers = with lib.maintainers; [
-      nazarewk
       saturn745
       loc
     ];
