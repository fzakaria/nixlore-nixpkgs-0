From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: set default for externallyConfiguredDrivers
Date: Sat, 28 Feb 2026 03:24:10 +0000
Message-ID: <495071.patch.3a5fd74e730b@nixpkgs.nixlore.dev>
In-Reply-To: <495071@nixpkgs.nixlore.dev>
References: <495071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495071/commits/3a5fd74e730b6f0232eef1524065afe3dfd93007
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index b33e6f4ddda1..e939931f8139 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -512,6 +512,7 @@ in
       externallyConfiguredDrivers = mkOption {
         type = types.listOf types.str;
         internal = true;
+        default = [ ];
         description = ''
           A list of externally configured drivers (by name). Modules that
           manually configure their drivers should add said drivers to this
