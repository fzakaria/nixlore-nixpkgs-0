From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hash_extender: add Darwin to badPlatforms
Date: Wed, 03 Jun 2026 00:54:43 +0000
Message-ID: <527357.patch.05fecb979e26@nixpkgs.nixlore.dev>
In-Reply-To: <527357@nixpkgs.nixlore.dev>
References: <527357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527357/commits/05fecb979e269f185a5de2f9380668f26c91ae54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hasn't been building for a while.

Link: https://hydra.nixos.org/build/325915848/nixlog/3
ZHF: https://github.com/NixOS/nixpkgs/issues/516381

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 71ed03f8d5664ee21bf8bab6640ac837ebe7731a)
---
 pkgs/by-name/ha/hash_extender/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/hash_extender/package.nix b/pkgs/by-name/ha/hash_extender/package.nix
index 4dc84bb5ba5c..af192e02f956 100644
--- a/pkgs/by-name/ha/hash_extender/package.nix
+++ b/pkgs/by-name/ha/hash_extender/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation {
     mainProgram = "hash_extender";
     homepage = "https://github.com/iagox86/hash_extender";
     license = lib.licenses.bsd3;
+    badPlatforms = lib.platforms.darwin;
     maintainers = [ ];
   };
 }
