From: "hetraeus" <fulmare90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.sameboy: correct description and home page
Date: Mon, 10 Nov 2025 20:35:06 +0000
Message-ID: <460466.patch.684af52e794d@nixpkgs.nixlore.dev>
In-Reply-To: <460466@nixpkgs.nixlore.dev>
References: <460466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460466/commits/684af52e794d79f696b104845d5a78f1e10e3d23
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/sameboy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/sameboy.nix b/pkgs/applications/emulators/libretro/cores/sameboy.nix
index 252976e3f85a..086e0c434fb1 100644
--- a/pkgs/applications/emulators/libretro/cores/sameboy.nix
+++ b/pkgs/applications/emulators/libretro/cores/sameboy.nix
@@ -24,8 +24,8 @@ mkLibretroCore {
   makefile = "Makefile";
 
   meta = {
-    description = "QuickNES libretro port";
-    homepage = "https://github.com/libretro/QuickNES_Core";
+    description = "SameBoy libretro port";
+    homepage = "https://github.com/libretro/SameBoy";
     license = lib.licenses.mit;
   };
 }
