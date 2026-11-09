From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-10-26 -> 0-unstable-2026-11-08
Date: Mon, 09 Nov 2026 12:32:13 +0000
Message-ID: <585425.patch.478f3de317a6@nixpkgs.nixlore.dev>
In-Reply-To: <585425@nixpkgs.nixlore.dev>
References: <585425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585425/commits/478f3de317a696f4cfb2bfd0463c8efe2012be67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index 4b61574ae30d..3f19033ca46a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "32958a89abd645ed20387c8d31d21ede3bc48161";
-    hash = "sha256-kVjaTroWc1/dJuf57SSPeKUNzFnVFi99bQ8WWCit62o=";
+    rev = "77016b4dff6c76beba08d24ea1c61ed2750bc0a7";
+    hash = "sha256-QoKdQrT5/oF81wfEKy9WnwFy5rj2x8vVk5RHSHdiw+4=";
   };
 
   makefile = "Makefile";
