From: "Dominik Saar" <dominik@saar.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/parallels-guest: apply nixfmt formatting
Date: Fri, 24 Apr 2026 09:35:04 +0000
Message-ID: <513034.patch.d554c58f5ea5@nixpkgs.nixlore.dev>
In-Reply-To: <513034@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034/commits/d554c58f5ea538cb6c1f7c4e48a32b166bb50967
X-GitHub-Login: dsaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/parallels-guest.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index 5402fe29ee7e..dd3d4665db36 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -60,7 +60,11 @@ in
       # prltoolsd mount scripts invoke coreutils (tail, mkdir, chmod)
       # and gnused (sed) without inheriting the service PATH in all
       # code paths. Make them available alongside prl-tools.
-      path = [ prl-tools pkgs.coreutils pkgs.gnused ];
+      path = [
+        prl-tools
+        pkgs.coreutils
+        pkgs.gnused
+      ];
       serviceConfig = {
         ExecStart = "${prl-tools}/bin/prltoolsd -f";
         PIDFile = "/var/run/prltoolsd.pid";
