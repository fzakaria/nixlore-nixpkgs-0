From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-08-06 -> 0-unstable-2026-08-23
Date: Sat, 15 Aug 2026 14:28:47 +0000
Message-ID: <552992.patch.2e928d04b845@nixpkgs.nixlore.dev>
In-Reply-To: <552992@nixpkgs.nixlore.dev>
References: <552992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552992/commits/2e928d04b84577adacc01a771b08d88c2ddb4fe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/fbneo.nix b/pkgs/applications/emulators/libretro/cores/fbneo.nix
index 7425285019b9..dc8dd171b20e 100644
--- a/pkgs/applications/emulators/libretro/cores/fbneo.nix
+++ b/pkgs/applications/emulators/libretro/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "ef1f64b7023bc511858e96b8961f99c18a09f112";
-    hash = "sha256-BW53MDOnHc2AwbphywZw4AK1+X/bA5RIDl3Ae3OSQpM=";
+    rev = "f3b774987e009d07f1322ebc4910532ed5b8c808";
+    hash = "sha256-DQt4S9lbO6/QgYdaV0a7kqECzHcFVXGznl6ouo63RGY=";
   };
 
   makefile = "Makefile";
