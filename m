From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] nixos/tests/tang: Remove auto-format-root-device
Date: Mon, 19 Oct 2026 04:21:16 +0000
Message-ID: <575840.patch.6af68348cd0b@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/6af68348cd0b15d616785e62194cb5179698158d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not seem to be needed.
---
 nixos/tests/tang.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/tang.nix b/nixos/tests/tang.nix
index d82b30af99f8..a64627380253 100644
--- a/nixos/tests/tang.nix
+++ b/nixos/tests/tang.nix
@@ -13,9 +13,6 @@
       ...
     }:
     {
-      imports = [
-        "${modulesPath}/../tests/common/auto-format-root-device.nix"
-      ];
       virtualisation = {
         emptyDiskImages = [ 512 ];
         useBootLoader = true;
