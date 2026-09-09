From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2000: 0-unstable-2026-07-28 -> 0-unstable-2026-09-01
Date: Wed, 09 Sep 2026 01:14:37 +0000
Message-ID: <561473.patch.4298af328cf4@nixpkgs.nixlore.dev>
In-Reply-To: <561473@nixpkgs.nixlore.dev>
References: <561473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561473/commits/4298af328cf453626bc74748613743675ca385b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2000.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2000.nix b/pkgs/by-name/li/libretroPackages/cores/mame2000.nix
index 90a62b154f71..966ff1422306 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2000.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2000.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "mame2000";
-  version = "0-unstable-2026-07-28";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2000-libretro";
-    rev = "f099ba44c7664906fd7e01cbed89d13a7e32dee1";
-    hash = "sha256-6DhPtvN8CzZl+jJ2ygQdvIJjvjA5Bqjho6KWGyJvOwQ=";
+    rev = "181b42e5da0d2f0c7a2e59244f23633ed594de2e";
+    hash = "sha256-ahyeOfany3ZiYKblb1e6QtLF+dRPeAPdZVgsudaZudo=";
   };
 
   makefile = "Makefile";
