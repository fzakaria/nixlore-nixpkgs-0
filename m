From: "lesbiannix" <lucy@c-base.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] networkmanager: 1.52.1 -> 1.54.1
Date: Thu, 25 Sep 2025 18:49:13 +0000
Message-ID: <446121.patch.274561cd1057@nixpkgs.nixlore.dev>
In-Reply-To: <446121@nixpkgs.nixlore.dev>
References: <446121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446121/commits/274561cd10575d02a2167abb180b79315cdd248f
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/tools/networking/networkmanager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 7a6d6d34a544..1ee997a60bff 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -55,7 +55,7 @@
   libnvme,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   # NBFT (NVMe Boot Firmware Table) support
-  withNbft ? libnvme != null,
+  withNbft ? false
 }:
 
 let
