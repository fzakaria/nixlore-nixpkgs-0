From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.opera: 0-unstable-2026-10-12 -> 0-unstable-2026-10-28
Date: Tue, 03 Nov 2026 08:24:29 +0000
Message-ID: <582585.patch.e30d9596a6d9@nixpkgs.nixlore.dev>
In-Reply-To: <582585@nixpkgs.nixlore.dev>
References: <582585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582585/commits/e30d9596a6d949af47d12bc8bc88157eafd230d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index b438f4e54cbf..29e699ac7cfb 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-10-12";
+  version = "0-unstable-2026-10-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "684926fe2079ba12b59d99082291c0a8fe780c67";
-    hash = "sha256-c1z5bXKn+bcakhoN6u3pXbvLLjd7xHf4kIJl6ZoWJhE=";
+    rev = "54fe4f3754e9b69c83ff50b5def5d6c60fef06ce";
+    hash = "sha256-FpzDTvKN10FRHW32ds3/qRUhexk2nsGjyw0f8sbc+kE=";
   };
 
   makefile = "Makefile";
