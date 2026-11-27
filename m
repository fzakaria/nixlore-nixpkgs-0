From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neonmodem: Correct meta.license
Date: Fri, 27 Nov 2026 19:32:16 +0000
Message-ID: <594315.patch.ecf9c23cc04b@nixpkgs.nixlore.dev>
In-Reply-To: <594315@nixpkgs.nixlore.dev>
References: <594315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594315/commits/ecf9c23cc04b94371a26d376f27501dc85a36abf
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neonmodem changed its license from GPL-3 to SEGV in [upstream b3b5ff2].

This was accidentally included in [#572880] without updating
`meta.license`.

[upstream b3b5ff2]: <https://github.com/mrusme/neonmodem/commit/b3b5ff28171bfbd51e4fd485bd8193c8f3d8a838>
[#572880]: <https://github.com/NixOS/nixpkgs/pull/572880>

Related-to: https://github.com/NixOS/nixpkgs/issues/593989
Related-to: https://github.com/NixOS/nixpkgs/pull/547878
---
 pkgs/by-name/ne/neonmodem/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
index 5006159f439d..a173b94e2129 100644
--- a/pkgs/by-name/ne/neonmodem/package.nix
+++ b/pkgs/by-name/ne/neonmodem/package.nix
@@ -44,10 +44,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://neonmodem.com";
     downloadPage = "https://github.com/mrusme/neonmodem/releases";
     changelog = "https://github.com/mrusme/neonmodem/releases/tag/v${finalAttrs.version}";
-
-    # license is expected to change with the next release (commit: b3b5ff2)
-    license = lib.licenses.gpl3Only;
-
+    license = lib.licenses.segv;
     maintainers = with lib.maintainers; [ acuteaangle ];
     mainProgram = "neonmodem";
   };
