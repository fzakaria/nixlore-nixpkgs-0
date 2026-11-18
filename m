From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-cli: 1.1.16717390 -> 1.1.16919734
Date: Wed, 18 Nov 2026 08:15:47 +0000
Message-ID: <589809.patch.989ec23e740e@nixpkgs.nixlore.dev>
In-Reply-To: <589809@nixpkgs.nixlore.dev>
References: <589809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589809/commits/989ec23e740ed30001f21fb2f51b7714bd98adef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 82e69d3c255c..28f453e4daaa 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -9,19 +9,19 @@
 }:
 
 let
-  version = "1.1.16717390";
+  version = "1.1.16919734";
   platformData = {
     x86_64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
-      hash = "sha256-s07Quu7/oqruJyDYJJG5dYNWluLlaEBEkHi+yIVDZWQ=";
+      hash = "sha256-mAN4Td8k1GmZKe7OUZ/6iwZq+pork71YdJs8bSyq7uw=";
     };
     aarch64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_arm64/android-cli";
-      hash = "sha256-QvH7k3OjmM5ytl+h1z3ctrekGavfRc8KKTtRvqEojqU=";
+      hash = "sha256-qmCxPQ7yLmci3oVn4GbOYDtasRFX2jsh162I7v4gTD0=";
     };
     aarch64-darwin = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
-      hash = "sha256-6cbhn17YFC4ol+C2i0duF2hjPldAqlS/wjR2fMJkAf4=";
+      hash = "sha256-tVnIuHNztDvTtLukVkyICJgcG3S8fhiqQfVb9q88P1s=";
     };
   };
 
