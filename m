From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix programs.kclock pointing to a non existing package
Date: Sun, 23 Nov 2025 21:35:07 +0000
Message-ID: <464388.patch.a2c9c0d790c7@nixpkgs.nixlore.dev>
In-Reply-To: <464388@nixpkgs.nixlore.dev>
References: <464388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464388/commits/a2c9c0d790c78fe03e3f0ba897c1b0c036d78b45
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kclock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/kclock.nix b/nixos/modules/programs/kclock.nix
index 9f40d71a9055..ac21121cf46d 100644
--- a/nixos/modules/programs/kclock.nix
+++ b/nixos/modules/programs/kclock.nix
@@ -6,7 +6,7 @@
 }:
 let
   cfg = config.programs.kclock;
-  kclockPkg = pkgs.libsForQt5.kclock;
+  kclockPkg = pkgs.kdePackages.kclock;
 in
 {
   options.programs.kclock = {
