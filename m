From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vecx: 0-unstable-2026-04-11 -> 0-unstable-2026-10-16
Date: Sun, 18 Oct 2026 14:55:46 +0000
Message-ID: <575632.patch.381a92851f53@nixpkgs.nixlore.dev>
In-Reply-To: <575632@nixpkgs.nixlore.dev>
References: <575632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575632/commits/381a92851f53f191075b005412d9cc797a820193
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vecx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vecx.nix b/pkgs/by-name/li/libretroPackages/cores/vecx.nix
index 02ac6cb67012..22cd9f852fbf 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vecx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vecx.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "vecx";
-  version = "0-unstable-2026-04-11";
+  version = "0-unstable-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-vecx";
-    rev = "8f671cc9d737f2890c3ce19e177e2984dcae121f";
-    hash = "sha256-gNHPmoCiqWg7vWapWBPwHPPogiXCvXfkyqsHuudKHDg=";
+    rev = "dccff5402a16d1ea7c112095a8e42632bf149506";
+    hash = "sha256-N6Erh5f3ASHa3cPyrugRb1AGRltF/AwWeEUAraSZ6UM=";
   };
 
   extraBuildInputs = [
