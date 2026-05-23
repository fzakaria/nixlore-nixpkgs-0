From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos/cosmic-greeter: add cosmic icons
Date: Sat, 23 May 2026 23:01:10 +0000
Message-ID: <523480.patch.178a6acd19e5@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/178a6acd19e528a70a356941bd92c2ce4182ea52
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this icons don't show up after the recent update.
---
 nixos/modules/services/display-managers/cosmic-greeter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index c908ff3e3de1..cc5df6c9ac36 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -26,6 +26,7 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [
       pkgs.cosmic-comp
+      pkgs.cosmic-icons
       cfg.package
     ];
 
