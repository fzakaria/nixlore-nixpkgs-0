From: "Jonas de Faria Alves" <jonasfa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] android-cli: 1.0.15498356 -> 1.1.16717390
Date: Tue, 27 Oct 2026 14:37:14 +0000
Message-ID: <579676.patch.97f1c4bb5e30@nixpkgs.nixlore.dev>
In-Reply-To: <579676@nixpkgs.nixlore.dev>
References: <579676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579676/commits/97f1c4bb5e3012ab3511cad04105ec71c961bb7e
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 985e14224784..e7698987a0b6 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -9,15 +9,15 @@
 }:
 
 let
-  version = "1.0.15498356";
+  version = "1.1.16717390";
   platformData = {
     x86_64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
-      hash = "sha256-TmwLwLKqnMCxWwtX8m50KflmisfeG3PjZsBs7z9vccU=";
+      hash = "sha256-s07Quu7/oqruJyDYJJG5dYNWluLlaEBEkHi+yIVDZWQ=";
     };
     aarch64-darwin = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
-      hash = "sha256-E3PC0Ivf6MoYRQu56dSD/49LI8DJZhXL27/o6daH0Sg=";
+      hash = "sha256-6cbhn17YFC4ol+C2i0duF2hjPldAqlS/wjR2fMJkAf4=";
     };
   };
 
