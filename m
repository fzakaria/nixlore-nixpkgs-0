From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openrazer: fix driver list
Date: Sat, 21 Feb 2026 17:35:01 +0000
Message-ID: <492823.patch.4d325e15d19e@nixpkgs.nixlore.dev>
In-Reply-To: <492823@nixpkgs.nixlore.dev>
References: <492823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492823/commits/4d325e15d19ea6ea5689f8c776178f4d209bacc6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed or merged a few of its kernel modules over the years.

See https://github.com/openrazer/openrazer/blob/v3.11.0/driver/Makefile
for the current list.
---
 nixos/modules/hardware/openrazer.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index f01c9bc66ef3..64a35dbef706 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -44,10 +44,8 @@ let
   drivers = [
     "razerkbd"
     "razermouse"
-    "razerfirefly"
     "razerkraken"
-    "razermug"
-    "razercore"
+    "razeraccessory"
   ];
 in
 {
