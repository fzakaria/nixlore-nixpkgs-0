From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/initrd/udevd: add Varlink API
Date: Wed, 02 Sep 2026 19:03:58 +0000
Message-ID: <559244.patch.4b2d32ab4de5@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244/commits/4b2d32ab4de518fe414dad197007b404e8bc4315
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 65ac35d76db5..e2fcbda5a1b9 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -458,6 +458,7 @@ in
       "initrd-udevadm-cleanup-db.service"
       "systemd-udevd-control.socket"
       "systemd-udevd-kernel.socket"
+      "systemd-udevd-varlink.socket"
       "systemd-udevd.service"
       "systemd-udev-trigger.service"
     ];
