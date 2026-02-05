From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] android-cli: 1.1.16919734 -> 1.1.17123800
Date: Thu, 05 Feb 2026 16:52:30 +0000
Message-ID: <487343.patch.728b63235ccb@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/728b63235ccb4ac78dc1d3c4225f42e8877247e3
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 28f453e4daaa..c69c9b8e5618 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -9,19 +9,19 @@
 }:
 
 let
-  version = "1.1.16919734";
+  version = "1.1.17123800";
   platformData = {
     x86_64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
-      hash = "sha256-mAN4Td8k1GmZKe7OUZ/6iwZq+pork71YdJs8bSyq7uw=";
+      hash = "sha256-E1Dk8YIBW4M/Xp6AynzejRT59geNEQ1E+++HshVWyT8=";
     };
     aarch64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_arm64/android-cli";
-      hash = "sha256-qmCxPQ7yLmci3oVn4GbOYDtasRFX2jsh162I7v4gTD0=";
+      hash = "sha256-quCFDc/fdTB7ynD2+U3/+3WuvaNEH8TRnfrrHsBrRtw=";
     };
     aarch64-darwin = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
-      hash = "sha256-tVnIuHNztDvTtLukVkyICJgcG3S8fhiqQfVb9q88P1s=";
+      hash = "sha256-sE4Mpa2cqavV7zNqnPZZmSrCNEHQ6v76Akegq9eKzoM=";
     };
   };
 
