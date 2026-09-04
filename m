From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.atari800: 0-unstable-2026-08-15 -> 0-unstable-2026-09-01
Date: Fri, 04 Sep 2026 16:04:14 +0000
Message-ID: <559949.patch.96921c1e7cbc@nixpkgs.nixlore.dev>
In-Reply-To: <559949@nixpkgs.nixlore.dev>
References: <559949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559949/commits/96921c1e7cbca889b8078f7228bc97532ec99fca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/atari800.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/atari800.nix b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
index 61b08054d776..c31cf056d6ec 100644
--- a/pkgs/by-name/li/libretroPackages/cores/atari800.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "atari800";
-  version = "0-unstable-2026-08-15";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-atari800";
-    rev = "cd721790a0aa0e0772810949abcf5bd699c15371";
-    hash = "sha256-aNAvnd1fTPuecCcTdLK8EJ6GjWdO3Dc5sLA8sRxqRAE=";
+    rev = "4e7fbc73765c1a9670c7506616046ad1d4ccda51";
+    hash = "sha256-U5fP0mQjqhOmynqYoQuV3mF+svUbfBjxiKYEN2W2+4U=";
   };
 
   makefile = "Makefile";
