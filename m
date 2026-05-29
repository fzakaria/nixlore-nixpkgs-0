From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmod: add maintainer joaosreis
Date: Fri, 29 May 2026 10:57:28 +0000
Message-ID: <525525.patch.28bd649acfc6@nixpkgs.nixlore.dev>
In-Reply-To: <525525@nixpkgs.nixlore.dev>
References: <525525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525525/commits/28bd649acfc6142e8f989544f99c306fb518db80
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index 31e21a00aaa4..8d991af68fca 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -159,7 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ]; # GPLv2+ for tools
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ artturin ];
+    maintainers = with lib.maintainers; [
+      artturin
+      joaosreis
+    ];
     teams = [ lib.teams.security-review ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "kernel" finalAttrs.version;
   };
