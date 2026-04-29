From: "Cafe da Silva" <cafe@pilao.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.dolphin: remove dontUseCmakeBuildDir
Date: Wed, 29 Apr 2026 17:59:58 +0000
Message-ID: <514806.patch.c1c8f44fdb57@nixpkgs.nixlore.dev>
In-Reply-To: <514806@nixpkgs.nixlore.dev>
References: <514806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514806/commits/c1c8f44fdb57622f972afa638597220880c823c5
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/dolphin.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index c8b606b24473..cd32ce5399ef 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -83,8 +83,6 @@ mkLibretroCore {
     (cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
-  dontUseCmakeBuildDir = false;
-
   meta = {
     description = "Port of Dolphin to libretro";
     homepage = "https://github.com/libretro/dolphin";
