From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-10-27 -> 0-unstable-2026-11-09
Date: Tue, 10 Nov 2026 15:21:22 +0000
Message-ID: <586182.patch.06940d7c079c@nixpkgs.nixlore.dev>
In-Reply-To: <586182@nixpkgs.nixlore.dev>
References: <586182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586182/commits/06940d7c079cd4f57cc7851cba90db6846580c37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index 0fcbde225089..7d3126eca490 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-10-27";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "1b63c8a3677cc8eb1292863c4fe8fc8f94674fc8";
-    hash = "sha256-B99wtCuHJGtTj0bD24XzvGbUY0baaEUHrmZU2FNHStk=";
+    rev = "72b8e67141d85ca5c9259f04563b49f7f92f928b";
+    hash = "sha256-TldYc+bSgq4cr5WGMd9E27J0OsBt/jZFxnBp6989RAo=";
     fetchSubmodules = true;
   };
 
