From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nixos-vars: change test to not enable the new CLI
Date: Wed, 29 Jul 2026 18:52:27 +0000
Message-ID: <547171.patch.6c24add10036@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/6c24add10036622b48ed30f008d720c85075c152
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-vars/basic-generators/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/nixos-vars/basic-generators/default.nix b/nixos/tests/nixos-vars/basic-generators/default.nix
index b5a1f27dcefe..a0d440341b0a 100644
--- a/nixos/tests/nixos-vars/basic-generators/default.nix
+++ b/nixos/tests/nixos-vars/basic-generators/default.nix
@@ -7,10 +7,6 @@
       nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
       environment.systemPackages = [ pkgs.nixos-vars ];
       environment.etc."nixos".source = ./config;
-      nix.settings.experimental-features = [
-        "nix-command"
-        "flakes"
-      ];
 
       system.extraDependencies = [
         (import ../collect-vars-scripts.nix {
