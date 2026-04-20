From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-user: update URL in comment
Date: Mon, 20 Apr 2026 05:58:52 +0000
Message-ID: <511652.patch.6df3f8db9a16@nixpkgs.nixlore.dev>
In-Reply-To: <511652@nixpkgs.nixlore.dev>
References: <511652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511652/commits/6df3f8db9a1659c23deafbff25d660314d69e581
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they delete old versions, so let's just use master and hope
this stays current.

Co-authored-by: Emily <vcs@emily.moe>
Link: https://github.com/NixOS/nixpkgs/pull/502485/changes#r3005185252
(cherry picked from commit 56ca1c308e4fdb4a2653d064b53ec091a858691c)
---
 pkgs/applications/virtualization/qemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 3a50f6771344..e51b0a71f29d 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -444,7 +444,7 @@ stdenv.mkDerivation (finalAttrs: {
     // lib.optionalAttrs (!toolsOnly && !userOnly) {
       mainProgram = "qemu-kvm";
     }
-    # userOnly: https://qemu.readthedocs.io/en/v9.0.2/user/main.html
+    # userOnly: https://qemu.readthedocs.io/en/master/user/main.html#supported-operating-systems
     // lib.optionalAttrs userOnly {
       platforms = with lib.platforms; (linux ++ freebsd ++ openbsd ++ netbsd);
       description = "QEMU User space emulator - launch executables compiled for one CPU on another CPU";
