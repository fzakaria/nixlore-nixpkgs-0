From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vba-next: 0-unstable-2026-08-31 -> 0-unstable-2026-11-26
Date: Fri, 04 Dec 2026 12:21:17 +0000
Message-ID: <597476.patch.06ff4bf4002a@nixpkgs.nixlore.dev>
In-Reply-To: <597476@nixpkgs.nixlore.dev>
References: <597476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597476/commits/06ff4bf4002a950e14da064bec91c24a29228784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vba-next.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vba-next.nix b/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
index 45295688c314..6dfc374a6776 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "vba-next";
-  version = "0-unstable-2026-08-31";
+  version = "0-unstable-2026-11-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vba-next";
-    rev = "788192f215ad0a1413f1625b40ebba3423fa0ade";
-    hash = "sha256-pxVno0flMRpdZiNeqOYZjjA7hzy6nmlwW0IbuLY6bFQ=";
+    rev = "3368846492beb2632d8d6b013582abb3b720689e";
+    hash = "sha256-1DnCOzyutmDQ3NKYwfdqqK7uTFOujpHkgTu94ZkY+tM=";
   };
 
   meta = {
