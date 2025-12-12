From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/nspawn-container: clarify format of virtualisation.systemd-nspawn option tree
Date: Fri, 12 Dec 2025 21:20:51 +0000
Message-ID: <470248.patch.835e38cf1ab1@nixpkgs.nixlore.dev>
In-Reply-To: <470248@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248/commits/835e38cf1ab166ff729b5a66932eac34cb9f3c9f
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nspawn-container/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index a16351856c40..a04120d277dd 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -146,7 +146,9 @@ in
     };
 
     virtualisation.systemd-nspawn = {
+
       package = lib.mkPackageOption pkgs "systemd" { };
+
       options = lib.mkOption {
         type = types.listOf types.str;
         default = [ ];
@@ -156,6 +158,7 @@ in
           See [systemd-nspawn docs](https://www.freedesktop.org/software/systemd/man/latest/systemd-nspawn.html) for a complete list.
         '';
       };
+
     };
   };
 
