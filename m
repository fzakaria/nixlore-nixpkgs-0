From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2025-08-29 -> 0-unstable-2025-09-12
Date: Sun, 14 Sep 2025 15:52:50 +0000
Message-ID: <442933.patch.e84019f8c872@nixpkgs.nixlore.dev>
In-Reply-To: <442933@nixpkgs.nixlore.dev>
References: <442933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442933/commits/e84019f8c872ed2a9bbb5195e3437a21cf1d792e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/flycast.nix b/pkgs/applications/emulators/libretro/cores/flycast.nix
index 39e922260fa4..78283a3ab104 100644
--- a/pkgs/applications/emulators/libretro/cores/flycast.nix
+++ b/pkgs/applications/emulators/libretro/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2025-08-29";
+  version = "0-unstable-2025-09-12";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "0243f81c264ea8d1bbaa107f26fb6644f767c1e8";
-    hash = "sha256-iLEOAOMzdhlG4qogJiAhdK03YZ57dAV15TwBBjK7iSY=";
+    rev = "ac32a8035243951803d8a8e9f45ad2317a2da91f";
+    hash = "sha256-JyC804cArKvrBYvChD1zUmzUAxQZyBvYswpuA9COvF8=";
     fetchSubmodules = true;
   };
 
