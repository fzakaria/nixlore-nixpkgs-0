From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: extend description for boot.initrd.systemd.initrdBin
Date: Sun, 07 Dec 2025 14:12:28 +0000
Message-ID: <468684.patch.6e6016250ea2@nixpkgs.nixlore.dev>
In-Reply-To: <468684@nixpkgs.nixlore.dev>
References: <468684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468684/commits/6e6016250ea2eba8aca8563e430b33d5459ce7ef
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 04c814b7ec6e..ba92b239ceff 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -297,6 +297,7 @@ in
       default = [ ];
       description = ''
         Packages to include in /bin for the stage 1 emergency shell.
+        populates /bin with symlinks /bin/foo -> /nix/store/.../bin/foo
       '';
     };
 
