From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: 10.2.2 -> 10.2.4
Date: Mon, 13 Jul 2026 18:36:00 +0000
Message-ID: <541562.patch.95a4cb1ee20d@nixpkgs.nixlore.dev>
In-Reply-To: <541562@nixpkgs.nixlore.dev>
References: <541562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541562/commits/95a4cb1ee20dc5e675ae5562196039a60b8f25f2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2026-3886
Fixes: CVE-2026-3890
Fixes: CVE-2024-6519
Fixes: CVE-2026-5763
Fixes: CVE-2026-5744
Fixes: CVE-2026-5761
Fixes: CVE-2026-6502
Fixes: CVE-2026-41435
Fixes: CVE-2026-41436
Fixes: CVE-2026-41437
Fixes: CVE-2026-41438
Fixes: CVE-2026-41439
Fixes: CVE-2026-41440
Fixes: CVE-2026-8341
Fixes: CVE-2026-48002
Fixes: CVE-2026-48003
Fixes: CVE-2026-8343
Fixes: CVE-2026-48004
Fixes: CVE-2026-48914
Fixes: CVE-2026-6425
Fixes: CVE-2026-48915
---
 pkgs/by-name/qe/qemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 31515f58d636..38b38b905da8 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -140,11 +140,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
-  version = "10.2.2";
+  version = "10.2.4";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-eEspb/KcFBeqcjI6vLLS6pq5dxck9Xfc14XDsE8h4XY=";
+    hash = "sha256-ghtUW5LxZeV93cysUHfXbU1DaiJllbiBOtWTBrv9B0Y=";
   };
 
   depsBuildBuild = [
