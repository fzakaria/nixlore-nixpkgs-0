From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: tests.shadow moved to tests.shadow.login
Date: Sat, 18 Jul 2026 06:17:54 +0000
Message-ID: <543134.patch.d80f324c322d@nixpkgs.nixlore.dev>
In-Reply-To: <543134@nixpkgs.nixlore.dev>
References: <543134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543134/commits/d80f324c322da056091e9823fa92571380f01991
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unblocks eval after the move in commit
963c03f40c7d945fa88ae0862fef0a490e21083c
---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index d6ec21f82226..219f386f3789 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -201,7 +201,7 @@ rec {
         (onFullSupported "nixos.tests.printing-socket")
         (onFullSupported "nixos.tests.proxy")
         (onFullSupported "nixos.tests.sddm.default")
-        (onFullSupported "nixos.tests.shadow")
+        (onFullSupported "nixos.tests.shadow.login")
         (onFullSupported "nixos.tests.simple-container")
         (onFullSupported "nixos.tests.simple-vm")
         (onFullSupported "nixos.tests.sway")
