From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/incus: support bzip2 and lz4 compression
Date: Sun, 30 Nov 2025 21:32:15 +0000
Message-ID: <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
In-Reply-To: <466666@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666/commits/88feed68a57c7f79aa05de00be076cb67ead9e86
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are supported upstream, so provide full support here:

https://github.com/lxc/incus/blob/a229a7cd59e8be258991808e4dce68b130c128ab/shared/archive/detect.go#L39
---
 nixos/modules/virtualisation/incus.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 5bd28551c5bc..46e73d896d1c 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -29,6 +29,7 @@ let
       attr
       bash
       btrfs-progs
+      bzip2
       cdrkit
       coreutils
       criu
@@ -48,6 +49,7 @@ let
       kmod
       libxfs
       lvm2
+      lz4
       lxcfs
       minio
       minio-client
