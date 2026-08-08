From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] kdePackages.kdegraphics-mobipocket: add darwin support
Date: Sat, 08 Aug 2026 20:22:31 +0000
Message-ID: <550592.patch.aa8c9c3134f9@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/aa8c9c3134f9bb8f545b422ba316c2c65fb82b38
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdegraphics-mobipocket/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/gear/kdegraphics-mobipocket/default.nix b/pkgs/kde/gear/kdegraphics-mobipocket/default.nix
index 56596b0537f6..190db98e4347 100644
--- a/pkgs/kde/gear/kdegraphics-mobipocket/default.nix
+++ b/pkgs/kde/gear/kdegraphics-mobipocket/default.nix
@@ -1,9 +1,12 @@
 {
   mkKdeDerivation,
   qt5compat,
+  lib,
 }:
 mkKdeDerivation {
   pname = "kdegraphics-mobipocket";
 
   extraBuildInputs = [ qt5compat ];
+
+  meta.platforms = lib.platforms.unix;
 }
