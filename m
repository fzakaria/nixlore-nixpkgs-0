From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/nspawn-container: assign getty TODO to @arianvp
Date: Fri, 12 Dec 2025 21:20:55 +0000
Message-ID: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
In-Reply-To: <470248@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248/commits/be846f5e47b56f33d1e83a1c3a68d920938aa5b6
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Arian van Putten <arian.vanputten@gmail.com>
---
 nixos/modules/virtualisation/nspawn-container/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index c3ab6f1e4873..6f303eec16df 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -70,7 +70,7 @@ in
   config = {
     boot.isNspawnContainer = true;
 
-    # Needed since nixpkgs 7fb2f407c01b017737eafc26b065d7f56434a992 removed the getty unit by default.
+    # TODO(arianvp): Remove after https://github.com/NixOS/nixpkgs/pull/480686 is merged
     console.enable = true;
 
     virtualisation.systemd-nspawn.options = [
