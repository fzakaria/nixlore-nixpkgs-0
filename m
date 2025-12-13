From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystem: fix doc by-id -> by-label
Date: Sat, 13 Dec 2025 18:13:25 +0000
Message-ID: <470509.patch.d27e8def02bd@nixpkgs.nixlore.dev>
In-Reply-To: <470509@nixpkgs.nixlore.dev>
References: <470509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470509/commits/d27e8def02bdbd98218653bb1ca80a253c71d5d9
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation was wrong, implementation already correct.
---
 nixos/modules/tasks/filesystems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 74b3b83f09f7..108c1b495c9e 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -185,7 +185,7 @@ let
           type = types.nullOr nonEmptyStr;
           description = ''
             Label of the device. This simply sets {option}`device` to
-            `/dev/disk/by-id/''${label}`. Note that devices will not
+            `/dev/disk/by-label/''${label}`. Note that devices will not
             have a label unless they contain a filesystem which
             supports labels, such as ext4 or fat32.
           '';
