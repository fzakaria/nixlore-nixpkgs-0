From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-11-09 -> 0-unstable-2026-11-22
Date: Sun, 22 Nov 2026 22:51:45 +0000
Message-ID: <591894.patch.d09f02c7cf48@nixpkgs.nixlore.dev>
In-Reply-To: <591894@nixpkgs.nixlore.dev>
References: <591894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591894/commits/d09f02c7cf48fc152540821b9315b036c5fe11d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index 7d3126eca490..5ec6ae2e17b1 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "72b8e67141d85ca5c9259f04563b49f7f92f928b";
-    hash = "sha256-TldYc+bSgq4cr5WGMd9E27J0OsBt/jZFxnBp6989RAo=";
+    rev = "105342d53fc181493cd372c8f1ebf5c49621ed1a";
+    hash = "sha256-sMbv3q5dOHjUYWX5kgwC/xcwFh8ANrR8q7D1tokDLdg=";
     fetchSubmodules = true;
   };
 
