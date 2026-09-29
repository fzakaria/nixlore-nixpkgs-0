From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixosTests.syncthing-no-settings: trim
Date: Tue, 29 Sep 2026 12:45:06 +0000
Message-ID: <568245.patch.c9c6a4afb025@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/c9c6a4afb025356de0f65ecfbbe86914601eb2f2
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unused packages from the test environment.
---
 nixos/tests/syncthing/no-settings.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/syncthing/no-settings.nix b/nixos/tests/syncthing/no-settings.nix
index 05e287a5ac1d..87c9a557819f 100644
--- a/nixos/tests/syncthing/no-settings.nix
+++ b/nixos/tests/syncthing/no-settings.nix
@@ -5,11 +5,6 @@
 
   containers = {
     a = {
-      environment.systemPackages = with pkgs; [
-        curl
-        libxml2
-        syncthing
-      ];
       services.syncthing = {
         enable = true;
       };
