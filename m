From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] freenukum: unbreak on darwin
Date: Tue, 01 Dec 2026 14:04:13 +0000
Message-ID: <596122.patch.9a84772a95d5@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122/commits/9a84772a95d570487b921104ca78f8e9a695c557
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/fr/freenukum/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fr/freenukum/package.nix b/pkgs/by-name/fr/freenukum/package.nix
index 30c2d43e3256..d3c321e9e3e9 100644
--- a/pkgs/by-name/fr/freenukum/package.nix
+++ b/pkgs/by-name/fr/freenukum/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitLab,
   makeDesktopItem,
@@ -74,6 +73,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://salsa.debian.org/silwol/freenukum/-/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ _0x4A6F ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
