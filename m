From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.desmume: 0-unstable-2026-08-23 -> 0-unstable-2026-09-20
Date: Tue, 22 Sep 2026 06:15:48 +0000
Message-ID: <565736.patch.3fd6035b3b8c@nixpkgs.nixlore.dev>
In-Reply-To: <565736@nixpkgs.nixlore.dev>
References: <565736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565736/commits/3fd6035b3b8cfe1896cbcc5286ddf8b6bf6e5e22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/desmume.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/desmume.nix b/pkgs/by-name/li/libretroPackages/cores/desmume.nix
index bd12fc589965..55efa34ccbf8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/desmume.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/desmume.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "desmume";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-09-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "desmume";
-    rev = "8f6b32cb9a5e310bd38520e7087ce7fa14765f15";
-    hash = "sha256-u1YTW7thPzmcse0XDs7WOu3foL7kf+urplOufQqawW8=";
+    rev = "95b4d798731caa809125b6c3c11d17cc332ff6ef";
+    hash = "sha256-hewHELQM+snFUDEwhzOapZbhcv0oHv1s0QHjn/FpNWg=";
   };
 
   extraBuildInputs = [
