From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-11-01 -> 0-unstable-2026-11-13
Date: Fri, 13 Nov 2026 04:07:15 +0000
Message-ID: <587501.patch.9d4dd6d0de54@nixpkgs.nixlore.dev>
In-Reply-To: <587501@nixpkgs.nixlore.dev>
References: <587501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587501/commits/9d4dd6d0de5479d41dc1765c874107f8d5e5ee6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index c54dfc981ff4..2a6d7ebe0d38 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-11-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "c906441de16dea5050c3be585dc31f9044a4b747";
-    hash = "sha256-GDqoFVRtdVqACYyN0jkl+fCRfXu6nrHSzKy6GahDIy4=";
+    rev = "b10aeadaba18663a7eb3a26f3c87f14d99971f71";
+    hash = "sha256-QSzGsVLr9F+pPuTIUg95yysEWKoyppYT4dbKMPQPLCY=";
     fetchSubmodules = true;
   };
 
