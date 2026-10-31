From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.swanstation: 0-unstable-2026-10-15 -> 0-unstable-2026-10-24
Date: Sat, 31 Oct 2026 22:11:39 +0000
Message-ID: <581556.patch.d6d0410a7df2@nixpkgs.nixlore.dev>
In-Reply-To: <581556@nixpkgs.nixlore.dev>
References: <581556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581556/commits/d6d0410a7df298fc151e5f2bb9595ad1308e726c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/swanstation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
index 32846b13dc26..cc9d102bd4b8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "swanstation";
-  version = "0-unstable-2026-10-15";
+  version = "0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "swanstation";
-    rev = "e436e9b85374def58d211df7f78880f0f4a917b4";
-    hash = "sha256-4WeqOmsFC3kQYC+3L5aapj/79TRLWZYWmUyDxCfwZl4=";
+    rev = "631f0fb31b809e0f889d7c551fe695788e39c1d3";
+    hash = "sha256-m6ImnlrdWplX6aRektSve+vHkCJ1nY7bnqQPYSY0+c8=";
   };
 
   extraNativeBuildInputs = [ cmake ];
