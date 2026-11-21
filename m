From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.blastem: 0-unstable-2026-11-08 -> 0-unstable-2026-11-21
Date: Sat, 21 Nov 2026 21:46:04 +0000
Message-ID: <591487.patch.af1880ed4a32@nixpkgs.nixlore.dev>
In-Reply-To: <591487@nixpkgs.nixlore.dev>
References: <591487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591487/commits/af1880ed4a32d1598ddec091bf437eaaea50fe7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/blastem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/blastem.nix b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
index baae77caca4e..f96bab60b0f6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/blastem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "blastem";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "blastem";
-    rev = "ec73825ece2a134beb7825a5fd6fd21a398ff12e";
-    hash = "sha256-/tKLDecaH7uXybLRHFThmOKG/XL4oTqDGVQl3DiWAKs=";
+    rev = "aa11275a99b3ea0ee477fed2844bb7d9f9faf3f6";
+    hash = "sha256-nSBX8e8ZHx1pGybc6ZKrlDGRZAQOaQHlcJnJ+jZ2OGg=";
   };
 
   # cpu_dsl.py generates the CPU cores at build time
