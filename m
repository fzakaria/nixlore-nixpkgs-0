From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware.nix: remove the `sata_inic162x` module from initrd
Date: Fri, 13 Nov 2026 05:36:11 +0000
Message-ID: <587513.patch.f44ccae2839a@nixpkgs.nixlore.dev>
In-Reply-To: <587513@nixpkgs.nixlore.dev>
References: <587513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587513/commits/f44ccae2839ab8b45d49cab32786e858f4d141e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream commit:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=96fdeb7e3fd8d937f8351ed90824c9d904e590a1

(cherry picked from commit 4517e2f343350414bc1d6f98f719d2abf5268a79)
---
 nixos/modules/hardware/all-hardware.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 38a5a7d67bae..7988bef79779 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -28,7 +28,6 @@ in
 
       "ata_piix"
 
-      "sata_inic162x"
       "sata_nv"
       "sata_promise"
       "sata_qstor"
