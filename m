From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu_test: Remove hostCpuOnly flag
Date: Mon, 13 Jul 2026 08:25:45 +0000
Message-ID: <541354.patch.00c97895aa82@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354/commits/00c97895aa823459f6326c3dd83e6da7bebcf5b8
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73ab09a75de3..24cd14a30caa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8022,7 +8022,6 @@ with pkgs;
 
   qemu_test = lowPrio (
     qemu.override {
-      hostCpuOnly = true;
       nixosTestRunner = true;
     }
   );
