From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] kdePackages.karchive: add darwin support
Date: Sun, 09 Aug 2026 16:05:06 +0000
Message-ID: <550837.patch.5e4357d8c163@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/5e4357d8c163a273c2c7abd2b36b0746e36bf507
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/karchive/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
index d9d15c9592a8..9bea05e445f4 100644
--- a/pkgs/kde/frameworks/karchive/default.nix
+++ b/pkgs/kde/frameworks/karchive/default.nix
@@ -3,6 +3,7 @@
   qttools,
   pkg-config,
   xz,
+  bzip2,
 }:
 mkKdeDerivation {
   pname = "karchive";
@@ -11,5 +12,8 @@ mkKdeDerivation {
     qttools
     pkg-config
   ];
-  extraBuildInputs = [ xz ];
+  extraBuildInputs = [
+    xz
+    bzip2
+  ];
 }
