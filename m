From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.qtile: remove leftover qtile-extra dep
Date: Wed, 06 Aug 2025 18:37:54 +0000
Message-ID: <431532.patch.bf3111256ce5@nixpkgs.nixlore.dev>
In-Reply-To: <431532@nixpkgs.nixlore.dev>
References: <431532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431532/commits/bf3111256ce5a0ed4fade5d80c9bd33eaea3448f
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/qtile/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
index cf0d932b9f16..dbed96c2f7d9 100644
--- a/nixos/tests/qtile/default.nix
+++ b/nixos/tests/qtile/default.nix
@@ -31,7 +31,6 @@
       services.xserver.windowManager.qtile = {
         enable = true;
         configFile = "${config-deriv}/config.py";
-        extraPackages = ps: [ ps.qtile-extras ];
       };
 
       services.displayManager.defaultSession = lib.mkForce "qtile";
