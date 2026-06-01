From: "yunfachi" <git@ynf.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/minimal: drop redundant udisks2 disable
Date: Mon, 01 Jun 2026 11:12:28 +0000
Message-ID: <526702.patch.3adb51d240a1@nixpkgs.nixlore.dev>
In-Reply-To: <526702@nixpkgs.nixlore.dev>
References: <526702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526702/commits/3adb51d240a1c0ed0ec9a6f5456fb43e3442e827
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`service.udisks2.enable` is disabled by default starting from f7637100655127dffbe14011b45be6a71f0e203d.
---
 nixos/modules/profiles/minimal.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index cdae31709812..18f981d9a670 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -30,7 +30,6 @@ in
 
   services = {
     logrotate.enable = mkDefault false;
-    udisks2.enable = mkDefault false;
   };
 
   xdg = {
