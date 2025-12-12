From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/nspawn-container: fix typo in comment
Date: Fri, 12 Dec 2025 21:20:49 +0000
Message-ID: <470248.patch.40f2d0b242fd@nixpkgs.nixlore.dev>
In-Reply-To: <470248@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248/commits/40f2d0b242fd107904a79c28ac473070e556fe18
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/nspawn-container/run-nspawn/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/default.nix b/nixos/modules/virtualisation/nspawn-container/run-nspawn/default.nix
index 477f8179d34e..3301e9a4d512 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/default.nix
@@ -1,6 +1,6 @@
 { python3Packages, systemd }:
 
 python3Packages.callPackage ./package.nix {
-  # We want `pkgs.systemd`, *not* `python3Packages.system`.
+  # We want `pkgs.systemd`, *not* `python3Packages.systemd`.
   inherit systemd;
 }
