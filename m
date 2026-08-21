From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.np2kai: 0-unstable-2026-06-19 -> 0-unstable-2026-08-15
Date: Fri, 21 Aug 2026 22:23:54 +0000
Message-ID: <555220.patch.45a516324841@nixpkgs.nixlore.dev>
In-Reply-To: <555220@nixpkgs.nixlore.dev>
References: <555220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555220/commits/45a516324841a6fd914f3856c38856da0b9445b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/np2kai.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/np2kai.nix b/pkgs/applications/emulators/libretro/cores/np2kai.nix
index b5a7edf8d4d5..ea4d69bbb3cc 100644
--- a/pkgs/applications/emulators/libretro/cores/np2kai.nix
+++ b/pkgs/applications/emulators/libretro/cores/np2kai.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "np2kai";
-  version = "0-unstable-2026-06-19";
+  version = "0-unstable-2026-08-15";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "e2dc9046aa5c786fcfbfb87e883457e421026e31";
-    hash = "sha256-35LWLk4U1B1NjXN94QN5nsMMXCmo+VKOVWhzFdZ79oc=";
+    rev = "c023417bca210bb9fb775cab4054046f5cb5f2de";
+    hash = "sha256-uJ4dxp5n7CBYVRZJ9J6ppBN51PVBOlZgImKRUlU7tMI=";
     fetchSubmodules = true;
   };
 
